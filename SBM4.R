#Step 1: Make sure the Cytoscape desktop is open.

# 1 Install and load RCy3.
if (!requireNamespace("BiocManager", quietly = TRUE)) 
  install.packages("BiocManager") 
BiocManager::install("RCy3")
library(RCy3)
#Step 3: Check the Cytoscape connection.

cytoscapePing()
cytoscapeVersionInfo()

#2Create a sample network
# Create edges
edges <- data.frame(  
  source=c("A","A","B","C","D"),  
  target=c("B","C","D","D","E"),  
  interaction="interacts" ) 
# Create nodes 
nodes <- data.frame(  
  id=c("A","B","C","D","E"),  
  type=c("kinase","kinase","TF","TF","receptor"),  
  score=c(5,3,4,2,6) )
# Send to Cytoscape
createNetworkFromDataFrames(nodes, edges,title="Toy Network", collection="LabSession")

#3 Style the network
# Create a new style 
style.name <- "LabStyle" 
createVisualStyle(style.name, 
                  defaults=list(NODE_SHAPE="ELLIPSE", NODE_SIZE=40, 
                                EDGE_TRANSPARENCY=120, NODE_LABEL_FONT_SIZE=14)) 
# Map node color to score 
setNodeColorMapping("score", c(2,6), c("#fee5d9","#a50f15"), 
                    style.name) 
# Map node shape to type setNodeShapeMapping("type",c("kinase","TF","receptor"),c("TRIANGLE","ELLIPSE","HEXAGON"),style.name)
# Apply style 
setVisualStyle(style.name)

#5 Run a built-in Cytoscape 
commandsRun('network analyze')


command
cyrestAPI() # CyREST API
commandsAPI() # Commands API


