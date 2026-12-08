;;; -*- lexical-binding: t; -*-
;;;;
;;;; AllBinary Open License Version 1
;;;; Copyright (c) 2011 AllBinary
;;;; 
;;;; By agreeing to this license you and any business entity you represent are
;;;; legally bound to the AllBinary Open License Version 1 legal agreement.
;;;; 
;;;; You may obtain the AllBinary Open License Version 1 legal agreement from
;;;; AllBinary or the root directory of AllBinary's AllBinary Platform repository.
;;;; 
;;;; Created By: Travis Berthelot
;;;;  
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.graphics.j2me.workarea.canvas

(defclass CanvasJPanel (JPanel)
  ((f_logUtil :initform nil)
   (f_guiLog :initform nil)
   (f_gameInputStrings :initform nil)
   (f_selectedTool :initform nil)
   (f_graphicItemHashMap :initform nil)
   (f_canvasDimension :initform nil)
   (f_angle :initform 0.0)
   (f_canvasTreeNode :initform nil)
   (f_frameLabel :initform nil)
   (f_workAreaJTreeJPanel :initform nil)
   (f_grid :initform nil)))

(JR.registerInterfaces (quote CanvasJPanel) (quote (MouseListener MouseMotionListener KeyListener MyGraphicItemEventListener )))

(defvar CanvasJPanel.jcell_frame :jnone)
(defun CanvasJPanel.jstatic_frame ()
  (when (eq CanvasJPanel.jcell_frame :jnone) (setq CanvasJPanel.jcell_frame 0) (setq CanvasJPanel.jcell_frame 0))
  CanvasJPanel.jcell_frame)
(defun CanvasJPanel.jset_frame (value) (setq CanvasJPanel.jcell_frame value))
(gv-define-simple-setter CanvasJPanel.jstatic_frame CanvasJPanel.jset_frame)

(defvar CanvasJPanel.jcell_gridColor :jnone)
(defun CanvasJPanel.jstatic_gridColor ()
  (when (eq CanvasJPanel.jcell_gridColor :jnone) (setq CanvasJPanel.jcell_gridColor nil) (setq CanvasJPanel.jcell_gridColor (Color.jnew_1 (jm_intValue_0 (slot-value (BasicColorFactory.jm_getInstance_0) 'f_WHITE)))))
  CanvasJPanel.jcell_gridColor)
(defun CanvasJPanel.jset_gridColor (value) (setq CanvasJPanel.jcell_gridColor value))
(gv-define-simple-setter CanvasJPanel.jstatic_gridColor CanvasJPanel.jset_gridColor)

(defvar CanvasJPanel.jcell_backgroundColor :jnone)
(defun CanvasJPanel.jstatic_backgroundColor ()
  (when (eq CanvasJPanel.jcell_backgroundColor :jnone) (setq CanvasJPanel.jcell_backgroundColor nil) (setq CanvasJPanel.jcell_backgroundColor (Color.jnew_1 (jm_intValue_0 (slot-value (BasicColorFactory.jm_getInstance_0) 'f_CLEAR_COLOR)))))
  CanvasJPanel.jcell_backgroundColor)
(defun CanvasJPanel.jset_backgroundColor (value) (setq CanvasJPanel.jcell_backgroundColor value))
(gv-define-simple-setter CanvasJPanel.jstatic_backgroundColor CanvasJPanel.jset_backgroundColor)

    
(defun CanvasJPanel.jnew_4 (l_workAreaJTreeJPanel l_dimension l_x l_y)
  (let ((this (make-instance 'CanvasJPanel)))
    (CanvasJPanel.jinit_4 this l_workAreaJTreeJPanel l_dimension l_x l_y)
    this))

(defun CanvasJPanel.jinit_4 (this l_workAreaJTreeJPanel l_dimension l_x l_y)
  (JR.superInit "JPanel" 0 this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_guiLog) (GuiLog.jm_getInstance_0))
    (setf (slot-value this 'f_gameInputStrings) (GameInputStrings.jm_getInstance_0))
    (setf (slot-value this 'f_selectedTool) nil)
    
    
    (setf (slot-value this 'f_angle) 0.0)
    
    
    
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_grid) (Grid.jnew_0))
        (condition-case jcaught (progn
            (setf (JR.lexicalField this 'f_workAreaJTreeJPanel) l_workAreaJTreeJPanel)
            (jm_initComponents_0 this)
            (jm_initMyComponents_0 this)
            (jm_setSize_1 this l_dimension)
            (jm_setCanvasSize_2 this l_x l_y)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (LOGGING.jm_contains_1 (LOGGING.jstatic_GRAPHICSCREATION))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_guiLog) "Constructor Error" this "contructor" l_e))))) (t (signal (car jcaught) (cdr jcaught))))))))
  this)

    
(defun CanvasJPanel.jnew_3 (l_workAreaJTreeJPanel l_dimension l_canvasDom)
  (let ((this (make-instance 'CanvasJPanel)))
    (CanvasJPanel.jinit_3 this l_workAreaJTreeJPanel l_dimension l_canvasDom)
    this))

(defun CanvasJPanel.jinit_3 (this l_workAreaJTreeJPanel l_dimension l_canvasDom)
  (JR.superInit "JPanel" 0 this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_guiLog) (GuiLog.jm_getInstance_0))
    (setf (slot-value this 'f_gameInputStrings) (GameInputStrings.jm_getInstance_0))
    (setf (slot-value this 'f_selectedTool) nil)
    
    
    (setf (slot-value this 'f_angle) 0.0)
    
    
    
    
  (let (l_graphicItemArray l_size l_graphicItemTreeNode l_index)
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_grid) (Grid.jnew_1 (jm_getGrid_0 l_canvasDom)))
        (condition-case jcaught (progn
            (setf (JR.lexicalField this 'f_workAreaJTreeJPanel) l_workAreaJTreeJPanel)
            (jm_initComponents_0 this)
            (jm_initMyComponents_0 this)
            (jm_setSize_1 this l_dimension)
            (jm_setCanvasSize_2 this (jm_getWidth_0 (jm_getDimension_0 l_canvasDom)) (jm_getHeight_0 (jm_getDimension_0 l_canvasDom)))
            (setf (JR.lexicalField this 'f_graphicItemHashMap) (jm_getGraphicItemHashMap_0 l_canvasDom))
            (setf l_graphicItemArray (jm_toArray_0 (jm_keySet_0 (JR.lexicalField this 'f_graphicItemHashMap))))
            (setf l_size (length l_graphicItemArray))
            (progn
                (setf l_index 0)
                (cl-block jbreak (while (< l_index l_size)
                    (cl-block jcontinue
                (setf l_graphicItemTreeNode (aref l_graphicItemArray l_index))
                (jm_add_1 (JR.lexicalField this 'f_canvasTreeNode) l_graphicItemTreeNode))
                    (setf l_index (JR.i32 (+ l_index 1))))))
            (jm_repaint_0 this)
            (jm_setAngle_1 this (jm_getAngle_0 l_canvasDom))
            (jm_updateTree_0 (JR.lexicalField this 'f_workAreaJTreeJPanel))
            (jm_expand_0 (JR.lexicalField this 'f_workAreaJTreeJPanel))
            (jm_repaint_0 (JR.lexicalField this 'f_workAreaJTreeJPanel))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (LOGGING.jm_contains_1 (LOGGING.jstatic_GRAPHICSCREATION))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_guiLog) "Constructor Error" this "contructor" l_e))))) (t (signal (car jcaught) (cdr jcaught))))))))
  this)

    
(unless (fboundp 'jm_initMyComponents_0) (cl-defgeneric jm_initMyComponents_0 (this)))
(cl-defmethod jm_initMyComponents_0 ((this CanvasJPanel))
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_frameLabel) (CanvasTreeLabel.jnew_1 (JR.concat "FrameLabel" (jm_toString_0 (CanvasJPanel.jstatic_frame)))))
        (setf (JR.lexicalField this 'f_canvasTreeNode) (DefaultMutableTreeNode.jnew_1 (JR.lexicalField this 'f_frameLabel)))
        (setf (CanvasJPanel.jstatic_frame) (JR.i32 (+ (CanvasJPanel.jstatic_frame) 1)))
        (jm_add_1 (JR.lexicalField this 'f_workAreaJTreeJPanel) (jm_getTreeNode_0 this))
        (setf (JR.lexicalField this 'f_graphicItemHashMap) (jm_createHashMap_0 (StdUtil.jm_getInstance_0)))
        (setf (slot-value (JR.lexicalField this 'f_grid) 'f_grid) (jm_createXY_2 (PointFactory.jm_getInstance_0) 0 0))
        (jm_setCanvasDimension_1 this (IntegerDimension.jnew_2 0 0))
        (setf (JR.lexicalField this 'f_selectedTool) nil)
        (jm_addKeyListener_1 this this)
        (jm_addMouseListener_1 this this)
        (jm_addMouseMotionListener_1 this this)
        (MyGraphicItemEventService.jm_addListener_1 this))))

    
(unless (fboundp 'jm_getTreeNode_0) (cl-defgeneric jm_getTreeNode_0 (this)))
(cl-defmethod jm_getTreeNode_0 ((this CanvasJPanel))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_canvasTreeNode)))))

    
(unless (fboundp 'jm_initComponents_0) (cl-defgeneric jm_initComponents_0 (this)))
(cl-defmethod jm_initComponents_0 ((this CanvasJPanel))
  (let ()
    (cl-block jreturn
        (jm_setLayout_1 this (GridLayout.jnew_2 1 1)))))

    
(unless (fboundp 'jm_setCanvasSize_2) (cl-defgeneric jm_setCanvasSize_2 (this p1 p2)))
(cl-defmethod jm_setCanvasSize_2 ((this CanvasJPanel) l_x l_y)
  (let ()
    (cl-block jreturn
        (setf (slot-value (JR.lexicalField this 'f_grid) 'f_isGridPossible) t)
        (if (<= l_x 0)
            (progn
            (setf (slot-value (JR.lexicalField this 'f_grid) 'f_isGridPossible) nil)
            (JR.throw (GraphicsException.jnew_3 (JR.concat "X Size Error: " (JR.str l_x)) this "setWorkAreaSize"))))
        (if (<= l_y 0)
            (progn
            (setf (slot-value (JR.lexicalField this 'f_grid) 'f_isGridPossible) nil)
            (JR.throw (GraphicsException.jnew_3 (JR.concat "Y Size Error: " (JR.str l_y)) this "setWorkAreaSize"))))
        (if (> l_x (jm_getWidth_0 this))
            (progn
            (setf (slot-value (JR.lexicalField this 'f_grid) 'f_isGridPossible) nil)))
        (if (> l_y (jm_getHeight_0 this))
            (progn
            (setf (slot-value (JR.lexicalField this 'f_grid) 'f_isGridPossible) nil)))
        (jm_setCanvasDimension_1 this (IntegerDimension.jnew_2 l_x l_y))
        (setf (slot-value (JR.lexicalField this 'f_grid) 'f_isChanged) t))))

    
(unless (fboundp 'jm_setGrid_1) (cl-defgeneric jm_setGrid_1 (this p1)))
(cl-defmethod jm_setGrid_1 ((this CanvasJPanel) l_point)
  (let ()
    (cl-block jreturn
        (jm_setGrid_2 this (jm_getX_0 l_point) (jm_getY_0 l_point)))))

    
(unless (fboundp 'jm_setGrid_2) (cl-defgeneric jm_setGrid_2 (this p1 p2)))
(cl-defmethod jm_setGrid_2 ((this CanvasJPanel) l_xSize l_ySize)
  (let ()
    (cl-block jreturn
        (condition-case jcaught (progn
            (if (or (>= l_xSize (JR.idiv (jm_getWidth_0 (jm_getCanvasDimension_0 this)) 2)) (< l_xSize 1))
                (progn
                (JR.throw (GraphicsException.jnew_3 (JR.concat (JR.concat (JR.concat "X Size Error: " (JR.str l_xSize)) " WorkArea X: ") (JR.str (jm_getWidth_0 (jm_getCanvasDimension_0 this)))) this "setGrid"))))
            (if (or (>= l_ySize (JR.idiv (jm_getHeight_0 (jm_getCanvasDimension_0 this)) 2)) (< l_ySize 1))
                (progn
                (JR.throw (GraphicsException.jnew_3 (JR.concat (JR.concat (JR.concat "Y Size Error" (JR.str l_ySize)) " WorkArea Y: ") (JR.str (jm_getHeight_0 (jm_getCanvasDimension_0 this)))) this "setGrid"))))
            (setf (slot-value (JR.lexicalField this 'f_grid) 'f_grid) (jm_createXY_2 (PointFactory.jm_getInstance_0) l_xSize l_ySize))
            (setf (slot-value (JR.lexicalField this 'f_grid) 'f_isChanged) t)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            nil)) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_setDefaultGrid_0) (cl-defgeneric jm_setDefaultGrid_0 (this)))
(cl-defmethod jm_setDefaultGrid_0 ((this CanvasJPanel))
  (let (l_xPixelsPerWorkAreaPixel l_yPixelsPerWorkAreaPixel)
    (cl-block jreturn
        (setf l_xPixelsPerWorkAreaPixel (JR.idiv (jm_getWidth_0 this) (jm_getWidth_0 (jm_getCanvasDimension_0 this))))
        (setf l_yPixelsPerWorkAreaPixel (JR.idiv (jm_getHeight_0 this) (jm_getHeight_0 (jm_getCanvasDimension_0 this))))
        (jm_setGrid_2 this 1 1)
        (setf (slot-value (JR.lexicalField this 'f_grid) 'f_isChanged) t))))

    
(unless (fboundp 'jm_getAngle_0) (cl-defgeneric jm_getAngle_0 (this)))
(cl-defmethod jm_getAngle_0 ((this CanvasJPanel))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_angle)))))

    
(unless (fboundp 'jm_setAngle_1) (cl-defgeneric jm_setAngle_1 (this p1)))
(cl-defmethod jm_setAngle_1 ((this CanvasJPanel) l_angle)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_angle) l_angle))))

    
(unless (fboundp 'jm_addAngle_1) (cl-defgeneric jm_addAngle_1 (this p1)))
(cl-defmethod jm_addAngle_1 ((this CanvasJPanel) l_angle)
  (let ()
    (cl-block jreturn
        (jm_setAngle_1 this (+ (JR.lexicalField this 'f_angle) l_angle)))))

    
(unless (fboundp 'jm_explodeAll_0) (cl-defgeneric jm_explodeAll_0 (this)))
(cl-defmethod jm_explodeAll_0 ((this CanvasJPanel))
  (let (l_newPoints l_graphicItemArray l_size l_graphicItemNode l_graphicItem l_newGraphicItem l_pointOne l_pointTwo l_index l_size2)
    (cl-block jreturn
        (setf l_newPoints (BasicArrayListD.jnew_0))
        (setf l_graphicItemArray (jm_toArray_0 (jm_keySet_0 (jm_getGraphicItemHashMap_0 this))))
        (setf l_size (length l_graphicItemArray))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_graphicItemNode (aref l_graphicItemArray l_index))
            (setf l_graphicItem (jm_get_1 (jm_getGraphicItemHashMap_0 this) l_graphicItemNode))
            (if (eq (jm_getName_0 l_graphicItem) (LinesGraphicItem.jm_getStaticName_0))
                (progn
                (cl-block jbreak (while (> (jm_getSize_0 (jm_getPointsInterface_0 l_graphicItem)) 2)
                        (cl-block jcontinue
                    (setf l_newGraphicItem (jm_getInstance_1 (jm_getInstance_1 (GraphicItemFactory.jm_getInstance_0) (jm_getName_0 l_graphicItem)) this))
                    (setf l_pointOne (GPoint.jm_getInstance_1 (jm_removePoint_0 l_graphicItem)))
                    (setf l_pointTwo (GPoint.jm_getInstance_1 (jm_removePoint_0 l_graphicItem)))
                    (if (and (not (null l_pointOne)) (not (null l_pointTwo)))
                        (progn
                        (jm_addPoint_1 l_newGraphicItem l_pointOne)
                        (jm_addPoint_1 l_newGraphicItem l_pointTwo)))
                    (jm_add_1 l_newPoints l_newGraphicItem)))))))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (setf l_size2 (jm_size_0 l_newPoints))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size2)
                (cl-block jcontinue
            (setf l_newGraphicItem (jm_get_1 l_newPoints l_index))
            (jm_add_1 (JR.lexicalField this 'f_canvasTreeNode) (jm_getTreeNode_0 l_newGraphicItem))
            (jm_put_2 (jm_getGraphicItemHashMap_0 this) (jm_getTreeNode_0 l_newGraphicItem) l_newGraphicItem))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (jm_updateTree_0 (JR.lexicalField this 'f_workAreaJTreeJPanel))
        (jm_expand_0 (JR.lexicalField this 'f_workAreaJTreeJPanel))
        (jm_repaint_0 (JR.lexicalField this 'f_workAreaJTreeJPanel)))))

    
(unless (fboundp 'jm_explode_2) (cl-defgeneric jm_explode_2 (this p1 p2)))
(cl-defmethod jm_explode_2 ((this CanvasJPanel) l_howMuch l_explosionType)
  (let (l_graphicItemArray l_size l_item l_basicArrayList l_newPoints l_angleDelta l_index)
    (cl-block jreturn
        (setf l_graphicItemArray (jm_toArray_0 (jm_keySet_0 (jm_getGraphicItemHashMap_0 this))))
        (setf l_size (length l_graphicItemArray))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_item (jm_get_1 (jm_getGraphicItemHashMap_0 this) (aref l_graphicItemArray l_index)))
            (setf l_basicArrayList (jm_createList_3 (VectorExplosionGenerator.jm_getInstance_0) (jm_getPoints_0 (jm_getPointsInterface_0 l_item)) l_howMuch (slot-value (VectorExplosionGenerator.jm_getInstance_0) 'f_RANDOM)))
            (setf l_newPoints (Points.jnew_0))
            (jm_addPoints_1 l_newPoints l_basicArrayList)
            (jm_setPointsInterface_1 l_item l_newPoints)
            (setf l_angleDelta (jm_getNextRandomAngle_1 (RandomRotationFactory.jm_getInstance_0) l_howMuch))
            (jm_setAngle_1 l_item l_angleDelta))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (jm_repaint_0 this))))

    
(unless (fboundp 'jm_mirror_0) (cl-defgeneric jm_mirror_0 (this)))
(cl-defmethod jm_mirror_0 ((this CanvasJPanel))
  (let (l_width l_graphicItemArray l_size l_item l_basicArrayList l_newPoints l_index)
    (cl-block jreturn
        (setf l_width (jm_getWidth_0 (jm_getCanvasDimension_0 this)))
        (setf l_graphicItemArray (jm_toArray_0 (jm_keySet_0 (jm_getGraphicItemHashMap_0 this))))
        (setf l_size (length l_graphicItemArray))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_item (jm_get_1 (jm_getGraphicItemHashMap_0 this) (aref l_graphicItemArray l_index)))
            (setf l_basicArrayList (jm_getInstance_2 (VectorMirrorGenerator.jm_getInstance_0) (jm_getPoints_0 (jm_getPointsInterface_0 l_item)) l_width))
            (setf l_newPoints (Points.jnew_0))
            (jm_addPoints_1 l_newPoints l_basicArrayList)
            (jm_setPointsInterface_1 l_item l_newPoints))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (jm_repaint_0 this))))

    
(unless (fboundp 'jm_center_0) (cl-defgeneric jm_center_0 (this)))
(cl-defmethod jm_center_0 ((this CanvasJPanel))
  (let ()
    (cl-block jreturn
        (jm_transform_1 (VectorCenterGenerator.jnew_0) (jm_getGraphicItemHashMap_0 this))
        (jm_repaint_0 this))))

    
(unless (fboundp 'jm_setNewTool_0) (cl-defgeneric jm_setNewTool_0 (this)))
(cl-defmethod jm_setNewTool_0 ((this CanvasJPanel))
  (let (l_newNode)
    (cl-block jreturn
        (condition-case jcaught (progn
            (jm_setStatus_1 (StatusFactory.jm_getInstance_0) "Tool Selected")
            (setf (JR.lexicalField this 'f_selectedTool) (jm_getInstance_1 (jm_getSelectedToolFactory_0 (ToolFactory.jm_getInstance_0)) this))
            (setf l_newNode (jm_getTreeNode_0 (JR.lexicalField this 'f_selectedTool)))
            (jm_put_2 (jm_getGraphicItemHashMap_0 this) l_newNode (JR.lexicalField this 'f_selectedTool))
            (jm_add_1 (JR.lexicalField this 'f_canvasTreeNode) l_newNode)
            (if (null (jm_getSelectedTool_0 this))
                (progn
                (JR.throw (GraphicsException.jnew_3 "No Tool Selected" this "setSelectedTool"))))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            nil)) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_duplicateGraphicItem_1) (cl-defgeneric jm_duplicateGraphicItem_1 (this p1)))
(cl-defmethod jm_duplicateGraphicItem_1 ((this CanvasJPanel) l_graphicItem)
  (let (l_graphicItemClone)
    (cl-block jreturn
        (setf l_graphicItemClone (jm_duplicate_0 l_graphicItem))
        (jm_put_2 (jm_getGraphicItemHashMap_0 this) (jm_getTreeNode_0 l_graphicItemClone) l_graphicItemClone)
        (jm_add_1 (JR.lexicalField this 'f_canvasTreeNode) (jm_getTreeNode_0 l_graphicItemClone)))))

    
(unless (fboundp 'jm_duplicateGraphicItemHashMap_1) (cl-defgeneric jm_duplicateGraphicItemHashMap_1 (this p1)))
(cl-defmethod jm_duplicateGraphicItemHashMap_1 ((this CanvasJPanel) l_hashMap)
  (let (l_mutableTreeNodeArray l_size l_treeNode l_graphicItem l_index)
    (cl-block jreturn
        (setf l_mutableTreeNodeArray (jm_toArray_0 (jm_keySet_0 l_hashMap)))
        (setf l_size (length l_mutableTreeNodeArray))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_treeNode (aref l_mutableTreeNodeArray l_index))
            (setf l_graphicItem (jm_get_1 l_hashMap l_treeNode))
            (jm_duplicateGraphicItem_1 this l_graphicItem))
                (setf l_index (JR.i32 (+ l_index 1)))))))))

    
(unless (fboundp 'jm_getGraphicItemHashMap_0) (cl-defgeneric jm_getGraphicItemHashMap_0 (this)))
(cl-defmethod jm_getGraphicItemHashMap_0 ((this CanvasJPanel))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_graphicItemHashMap)))))

    
(unless (fboundp 'jm_getXPixelsPerWorkAreaPixel_0) (cl-defgeneric jm_getXPixelsPerWorkAreaPixel_0 (this)))
(cl-defmethod jm_getXPixelsPerWorkAreaPixel_0 ((this CanvasJPanel))
  (let (l_x)
    (cl-block jreturn
        (setf l_x (JR.idiv (JR.i32 (* (jm_getX_0 (slot-value (jm_getGrid_0 this) 'f_grid)) (JR.i32 (- (jm_getWidth_0 this) 10)))) (jm_getWidth_0 (jm_getCanvasDimension_0 this))))
        (if (= (jm_getZoom_0 (jm_getGrid_0 this)) 1)
            (progn
            (cl-return-from jreturn 1))
            (progn
            (cl-return-from jreturn l_x))))))

    
(unless (fboundp 'jm_getYPixelsPerWorkAreaPixel_0) (cl-defgeneric jm_getYPixelsPerWorkAreaPixel_0 (this)))
(cl-defmethod jm_getYPixelsPerWorkAreaPixel_0 ((this CanvasJPanel))
  (let (l_y)
    (cl-block jreturn
        (setf l_y (JR.idiv (JR.i32 (* (jm_getY_0 (slot-value (jm_getGrid_0 this) 'f_grid)) (JR.i32 (- (jm_getHeight_0 this) 10)))) (jm_getHeight_0 (jm_getCanvasDimension_0 this))))
        (if (= (jm_getZoom_0 (jm_getGrid_0 this)) 1)
            (progn
            (cl-return-from jreturn 1))
            (progn
            (cl-return-from jreturn l_y))))))

    
(unless (fboundp 'jm_getSelectedTool_0) (cl-defgeneric jm_getSelectedTool_0 (this)))
(cl-defmethod jm_getSelectedTool_0 ((this CanvasJPanel))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_selectedTool)))))

    
(unless (fboundp 'jm_drawItems_1) (cl-defgeneric jm_drawItems_1 (this p1)))
(cl-defmethod jm_drawItems_1 ((this CanvasJPanel) l_graphics)
  (let (l_angleDouble l_graphicItemArray l_size l_item l_index)
    (cl-block jreturn
        (setf l_angleDouble (JR.lexicalField this 'f_angle))
        (setf l_graphicItemArray (jm_toArray_0 (jm_keySet_0 (jm_getGraphicItemHashMap_0 this))))
        (setf l_size (length l_graphicItemArray))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_item (jm_get_1 (jm_getGraphicItemHashMap_0 this) (aref l_graphicItemArray l_index)))
            (jm_paint_5 l_item l_graphics l_angleDouble (jm_getCanvasDimension_0 this) (jm_getXPixelsPerWorkAreaPixel_0 this) (jm_getYPixelsPerWorkAreaPixel_0 this)))
                (setf l_index (JR.i32 (+ l_index 1)))))))))

    
(unless (fboundp 'jm_drawGrid_1) (cl-defgeneric jm_drawGrid_1 (this p1)))
(cl-defmethod jm_drawGrid_1 ((this CanvasJPanel) l_graphics)
  (let (l_xAdjust l_yAdjust l_xLeft l_yUpper l_xRight l_yLower l_value)
    (cl-block jreturn
        (setf l_xAdjust (JR.idiv (JR.rem (jm_getWidth_0 this) (jm_getXPixelsPerWorkAreaPixel_0 this)) 2))
        (setf l_yAdjust (JR.idiv (JR.rem (jm_getHeight_0 this) (jm_getYPixelsPerWorkAreaPixel_0 this)) 2))
        (setf l_xLeft l_xAdjust)
        (setf l_yUpper l_yAdjust)
        (setf l_xRight (JR.i32 (- (jm_getWidth_0 this) l_xAdjust)))
        (setf l_yLower (JR.i32 (- (jm_getHeight_0 this) l_yAdjust)))
        (jm_setColor_1 l_graphics (CanvasJPanel.jstatic_gridColor))
        (progn
            (setf l_value l_yAdjust)
            (cl-block jbreak (while (<= l_value (JR.i32 (- (jm_getHeight_0 this) l_yAdjust)))
                (cl-block jcontinue
            (jm_drawLine_4 l_graphics l_xLeft l_value l_xRight l_value))
                (setf l_value (JR.i32 (+ l_value (jm_getYPixelsPerWorkAreaPixel_0 this)))))))
        (progn
            (setf l_value l_xAdjust)
            (cl-block jbreak (while (<= l_value (JR.i32 (- (jm_getWidth_0 this) l_xAdjust)))
                (cl-block jcontinue
            (jm_drawLine_4 l_graphics l_value l_yUpper l_value l_yLower))
                (setf l_value (JR.i32 (+ l_value (jm_getYPixelsPerWorkAreaPixel_0 this))))))))))

    
(unless (fboundp 'jm_paint_1) (cl-defgeneric jm_paint_1 (this p1)))
(cl-defmethod jm_paint_1 ((this CanvasJPanel) l_graphics)
  (let ()
    (cl-block jreturn
        (condition-case jcaught (progn
            (if (slot-value (jm_getGrid_0 this) 'f_isChanged)
                (progn
                (jm_setColor_1 l_graphics (CanvasJPanel.jstatic_backgroundColor))
                (jm_fillRect_4 l_graphics 0 0 (jm_getWidth_0 this) (jm_getHeight_0 this))
                (if (and (and (> (jm_getZoom_0 (jm_getGrid_0 this)) 2) (slot-value (jm_getGrid_0 this) 'f_isGridOn)) (slot-value (jm_getGrid_0 this) 'f_isGridPossible))
                    (progn
                    (jm_setDefaultGrid_0 this)
                    (jm_drawGrid_1 this l_graphics)))
                (jm_drawItems_1 this l_graphics)
                (jm_drawString_3 l_graphics (jm_toString_0 (jm_getAngle_0 this)) (JR.i32 (- (jm_getWidth_0 this) 75)) (JR.i32 (- (jm_getHeight_0 this) 15)))
                (setf (slot-value (JR.lexicalField this 'f_grid) 'f_isChanged) nil)))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            nil)) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_repaint_0) (cl-defgeneric jm_repaint_0 (this)))
(cl-defmethod jm_repaint_0 ((this CanvasJPanel))
  (let ()
    (cl-block jreturn
        (if (not (null (JR.lexicalField this 'f_grid)))
            (progn
            (setf (slot-value (JR.lexicalField this 'f_grid) 'f_isChanged) t)))
        (JR.superCall (quote JPanel) (function jm_repaint_0) this))))

    
(unless (fboundp 'jm_toDom_0) (cl-defgeneric jm_toDom_0 (this)))
(cl-defmethod jm_toDom_0 ((this CanvasJPanel))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_toDom_0 (CanvasDom.jnew_1 this))))))

    
(unless (fboundp 'jm_changed_0) (cl-defgeneric jm_changed_0 (this)))
(cl-defmethod jm_changed_0 ((this CanvasJPanel))
  (let ()
    (cl-block jreturn
        (setf (slot-value (JR.lexicalField this 'f_grid) 'f_isChanged) t))))

    
(unless (fboundp 'jm_mouseClicked_1) (cl-defgeneric jm_mouseClicked_1 (this p1)))
(cl-defmethod jm_mouseClicked_1 ((this CanvasJPanel) l_mouseEvent)
  (let (l_graphicItem)
    (cl-block jreturn
        (jm_setStatusNoLog_1 (StatusFactory.jm_getInstance_0) (JR.concat (slot-value (MouseStrings.jm_getInstance_0) 'f_MOUSE_CLICKED_LABEL) (JR.str (jm_logMouseEvent_1 this l_mouseEvent))))
        (if (and (not (null (jm_getSelectedTool_0 this))) (jm_isActive_0 (jm_getSelectedTool_0 this)))
            (progn
            (setf l_graphicItem (jm_getSelectedTool_0 this))
            (jm_mouseClicked_3 l_graphicItem l_mouseEvent (jm_getXPixelsPerWorkAreaPixel_0 this) (jm_getYPixelsPerWorkAreaPixel_0 this)))
            (progn
            (jm_setNewTool_0 this)
            (setf l_graphicItem (jm_getSelectedTool_0 this))
            (if (not (null l_graphicItem))
                (progn
                (jm_mouseClicked_3 l_graphicItem l_mouseEvent (jm_getXPixelsPerWorkAreaPixel_0 this) (jm_getYPixelsPerWorkAreaPixel_0 this))))))
        (setf (slot-value (JR.lexicalField this 'f_grid) 'f_isChanged) t)
        (jm_repaint_0 this)
        (jm_updateTree_0 (JR.lexicalField this 'f_workAreaJTreeJPanel))
        (jm_expand_0 (JR.lexicalField this 'f_workAreaJTreeJPanel))
        (jm_repaint_0 (JR.lexicalField this 'f_workAreaJTreeJPanel)))))

    
(unless (fboundp 'jm_mouseEntered_1) (cl-defgeneric jm_mouseEntered_1 (this p1)))
(cl-defmethod jm_mouseEntered_1 ((this CanvasJPanel) l_mouseEvent)
  (let ()
    (cl-block jreturn
        (jm_setStatusNoLog_1 (StatusFactory.jm_getInstance_0) (jm_logMouseEvent_1 this l_mouseEvent)))))

    
(unless (fboundp 'jm_mouseExited_1) (cl-defgeneric jm_mouseExited_1 (this p1)))
(cl-defmethod jm_mouseExited_1 ((this CanvasJPanel) l_mouseEvent)
  (let ()
    (cl-block jreturn
        (jm_setStatusNoLog_1 (StatusFactory.jm_getInstance_0) (jm_logMouseEvent_1 this l_mouseEvent)))))

    
(unless (fboundp 'jm_mousePressed_1) (cl-defgeneric jm_mousePressed_1 (this p1)))
(cl-defmethod jm_mousePressed_1 ((this CanvasJPanel) l_mouseEvent)
  (let (l_graphicItem)
    (cl-block jreturn
        (jm_setStatusNoLog_1 (StatusFactory.jm_getInstance_0) (JR.concat (slot-value (MouseStrings.jm_getInstance_0) 'f_MOUSE_PRESSED_LABEL) (JR.str (jm_logMouseEvent_1 this l_mouseEvent))))
        (if (not (null (jm_getSelectedTool_0 this)))
            (progn
            (setf l_graphicItem (jm_getSelectedTool_0 this))
            (jm_mousePressed_3 l_graphicItem l_mouseEvent (jm_getXPixelsPerWorkAreaPixel_0 this) (jm_getYPixelsPerWorkAreaPixel_0 this))))
        (jm_requestFocus_0 this)
        (setf (slot-value (JR.lexicalField this 'f_grid) 'f_isChanged) t)
        (jm_repaint_0 this))))

    
(unless (fboundp 'jm_mouseReleased_1) (cl-defgeneric jm_mouseReleased_1 (this p1)))
(cl-defmethod jm_mouseReleased_1 ((this CanvasJPanel) l_mouseEvent)
  (let (l_graphicItem)
    (cl-block jreturn
        (jm_setStatusNoLog_1 (StatusFactory.jm_getInstance_0) (JR.concat (slot-value (MouseStrings.jm_getInstance_0) 'f_MOUSE_RELEASED_LABEL) (JR.str (jm_logMouseEvent_1 this l_mouseEvent))))
        (setf l_graphicItem (jm_getSelectedTool_0 this))
        (if (not (null l_graphicItem))
            (progn
            (jm_mouseReleased_3 l_graphicItem l_mouseEvent (jm_getXPixelsPerWorkAreaPixel_0 this) (jm_getYPixelsPerWorkAreaPixel_0 this))))
        (jm_requestFocus_0 this)
        (setf (slot-value (JR.lexicalField this 'f_grid) 'f_isChanged) t)
        (jm_repaint_0 this))))

    
(unless (fboundp 'jm_mouseDragged_1) (cl-defgeneric jm_mouseDragged_1 (this p1)))
(cl-defmethod jm_mouseDragged_1 ((this CanvasJPanel) l_mouseEvent)
  (let (l_graphicItem)
    (cl-block jreturn
        (jm_setStatusNoLog_1 (StatusFactory.jm_getInstance_0) (JR.concat (slot-value (MouseStrings.jm_getInstance_0) 'f_MOUSE_DRAGGED_LABEL) (JR.str (jm_logMouseEvent_1 this l_mouseEvent))))
        (setf l_graphicItem (jm_getSelectedTool_0 this))
        (if (not (null l_graphicItem))
            (progn
            (jm_mouseDragged_3 l_graphicItem l_mouseEvent (jm_getXPixelsPerWorkAreaPixel_0 this) (jm_getYPixelsPerWorkAreaPixel_0 this))))
        (jm_requestFocus_0 this)
        (setf (slot-value (JR.lexicalField this 'f_grid) 'f_isChanged) t)
        (jm_repaint_0 this))))

    
(unless (fboundp 'jm_mouseMoved_1) (cl-defgeneric jm_mouseMoved_1 (this p1)))
(cl-defmethod jm_mouseMoved_1 ((this CanvasJPanel) l_mouseEvent)
  (let (l_graphicItem)
    (cl-block jreturn
        (jm_setStatusNoLog_1 (StatusFactory.jm_getInstance_0) (JR.concat (slot-value (MouseStrings.jm_getInstance_0) 'f_MOUSE_MOVED_LABEL) (JR.str (jm_logMouseEvent_1 this l_mouseEvent))))
        (if (and (not (null (jm_getSelectedTool_0 this))) (jm_isActive_0 (jm_getSelectedTool_0 this)))
            (progn
            (setf l_graphicItem (jm_getSelectedTool_0 this))
            (jm_mouseMoved_3 l_graphicItem l_mouseEvent (jm_getXPixelsPerWorkAreaPixel_0 this) (jm_getYPixelsPerWorkAreaPixel_0 this))))
        (jm_requestFocus_0 this)
        (setf (slot-value (JR.lexicalField this 'f_grid) 'f_isChanged) t)
        (jm_repaint_0 this))))

    
(unless (fboundp 'jm_logMouseEvent_1) (cl-defgeneric jm_logMouseEvent_1 (this p1)))
(cl-defmethod jm_logMouseEvent_1 ((this CanvasJPanel) l_mouseEvent)
  (let (l_stringBuffer)
    (cl-block jreturn
        (setf l_stringBuffer (StringMaker.jnew_0))
        (jm_append_1 l_stringBuffer (slot-value (PositionStrings.jm_getInstance_0) 'f_X_LABEL))
        (jm_appendint_1 l_stringBuffer (JR.idiv (jm_getX_0 l_mouseEvent) (jm_getXPixelsPerWorkAreaPixel_0 this)))
        (jm_append_1 l_stringBuffer (slot-value (CommonSeps.jm_getInstance_0) 'f_SPACE))
        (jm_append_1 l_stringBuffer (slot-value (PositionStrings.jm_getInstance_0) 'f_Y_LABEL))
        (jm_appendint_1 l_stringBuffer (JR.idiv (jm_getY_0 l_mouseEvent) (jm_getYPixelsPerWorkAreaPixel_0 this)))
        (cl-return-from jreturn (jm_toString_0 l_stringBuffer)))))

    
(unless (fboundp 'jm_keyPressed_1) (cl-defgeneric jm_keyPressed_1 (this p1)))
(cl-defmethod jm_keyPressed_1 ((this CanvasJPanel) l_keyEvent)
  (let (l_graphicItemArray l_size l_graphicItemInterface l_keyCode l_index l_commonStrings l_graphicItem)
    (cl-block jreturn
        (jm_setStatus_1 (StatusFactory.jm_getInstance_0) "Key Pressed")
        (condition-case jcaught (progn
            (setf l_graphicItemArray (jm_toArray_0 (jm_keySet_0 (JR.lexicalField this 'f_graphicItemHashMap))))
            (setf l_size (length l_graphicItemArray))
            (progn
                (setf l_index 0)
                (cl-block jbreak (while (< l_index l_size)
                    (cl-block jcontinue
                (setf l_graphicItemInterface (jm_get_1 (JR.lexicalField this 'f_graphicItemHashMap) (aref l_graphicItemArray l_index)))
                (setf l_keyCode (jm_getKeyCode_0 l_keyEvent))
                (if (jm_isActive_0 l_graphicItemInterface)
                    (progn
                    (if (= l_keyCode (slot-value l_keyEvent 'f_VK_UP))
                        (progn
                        (jm_translate_2 l_graphicItemInterface 0 (JR.i32 (- 1))))
                        (if (= l_keyCode (slot-value l_keyEvent 'f_VK_DOWN))
                        (progn
                        (jm_translate_2 l_graphicItemInterface 0 1))
                        (if (= l_keyCode (slot-value l_keyEvent 'f_VK_LEFT))
                        (progn
                        (jm_translate_2 l_graphicItemInterface (JR.i32 (- 1)) 0))
                        (if (= l_keyCode (slot-value l_keyEvent 'f_VK_RIGHT))
                        (progn
                        (jm_translate_2 l_graphicItemInterface 1 0)))))))))
                    (setf l_index (JR.i32 (+ l_index 1))))))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_commonStrings (CommonStrings.jm_getInstance_0))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value l_commonStrings 'f_EXCEPTION) this (slot-value (JR.lexicalField this 'f_gameInputStrings) 'f_KEY_PRESSED) l_e))) (t (signal (car jcaught) (cdr jcaught))))))
        (if (and (not (null (jm_getSelectedTool_0 this))) (jm_isActive_0 (jm_getSelectedTool_0 this)))
            (progn
            (jm_setStatus_1 (StatusFactory.jm_getInstance_0) "Key Pressed for Tool")
            (setf l_graphicItem (jm_getSelectedTool_0 this))
            (jm_keyPressed_1 l_graphicItem l_keyEvent))
            (progn
            (jm_setNewTool_0 this)))
        (setf (slot-value (JR.lexicalField this 'f_grid) 'f_isChanged) t)
        (jm_repaint_0 this))))

    
(unless (fboundp 'jm_keyReleased_1) (cl-defgeneric jm_keyReleased_1 (this p1)))
(cl-defmethod jm_keyReleased_1 ((this CanvasJPanel) l_keyEvent)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_keyTyped_1) (cl-defgeneric jm_keyTyped_1 (this p1)))
(cl-defmethod jm_keyTyped_1 ((this CanvasJPanel) l_keyEvent)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_delete_1) (cl-defgeneric jm_delete_1 (this p1)))
(cl-defmethod jm_delete_1 ((this CanvasJPanel) l_evt)
  (let ()
    (cl-block jreturn
        (jm_remove_1 (jm_getGraphicItemHashMap_0 this) (jm_getTreeNode_0 l_evt))
        (jm_updateTree_0 (JR.lexicalField this 'f_workAreaJTreeJPanel))
        (jm_expand_0 (JR.lexicalField this 'f_workAreaJTreeJPanel))
        (jm_repaint_0 (JR.lexicalField this 'f_workAreaJTreeJPanel)))))

    
(unless (fboundp 'jm_deselect_1) (cl-defgeneric jm_deselect_1 (this p1)))
(cl-defmethod jm_deselect_1 ((this CanvasJPanel) l_evt)
  (let (l_graphicItemInterface)
    (cl-block jreturn
        (setf l_graphicItemInterface (jm_get_1 (jm_getGraphicItemHashMap_0 this) (jm_getTreeNode_0 l_evt)))
        (if (not (null l_graphicItemInterface))
            (progn
            (jm_setColor_1 l_graphicItemInterface (Color.jstatic_WHITE))
            (jm_deactivate_0 l_graphicItemInterface)
            (jm_repaint_0 (JR.lexicalField this 'f_workAreaJTreeJPanel)))))))

    
(unless (fboundp 'jm_highlight_1) (cl-defgeneric jm_highlight_1 (this p1)))
(cl-defmethod jm_highlight_1 ((this CanvasJPanel) l_evt)
  (let (l_graphicItemInterface)
    (cl-block jreturn
        (setf l_graphicItemInterface (jm_get_1 (jm_getGraphicItemHashMap_0 this) (jm_getTreeNode_0 l_evt)))
        (if (not (null l_graphicItemInterface))
            (progn
            (jm_setColor_1 l_graphicItemInterface (Color.jstatic_YELLOW))
            (jm_activate_0 l_graphicItemInterface)
            (jm_repaint_0 (JR.lexicalField this 'f_workAreaJTreeJPanel)))))))

    
(unless (fboundp 'jm_duplicate_0) (cl-defgeneric jm_duplicate_0 (this)))
(cl-defmethod jm_duplicate_0 ((this CanvasJPanel))
  (let (l_newCanvasJPanel)
    (cl-block jreturn
        (setf l_newCanvasJPanel (CanvasJPanel.jnew_4 (JR.lexicalField this 'f_workAreaJTreeJPanel) (jm_getSize_0 this) (jm_getWidth_0 (jm_getCanvasDimension_0 this)) (jm_getHeight_0 (jm_getCanvasDimension_0 this))))
        (jm_setGrid_1 l_newCanvasJPanel (jm_getGrid_0 (jm_getGrid_0 this)))
        (jm_setAngle_1 l_newCanvasJPanel (jm_getAngle_0 this))
        (jm_duplicateGraphicItemHashMap_1 l_newCanvasJPanel (jm_getGraphicItemHashMap_0 this))
        (jm_updateTree_0 (JR.lexicalField this 'f_workAreaJTreeJPanel))
        (jm_expand_0 (JR.lexicalField this 'f_workAreaJTreeJPanel))
        (jm_repaint_0 (JR.lexicalField this 'f_workAreaJTreeJPanel))
        (cl-return-from jreturn l_newCanvasJPanel))))

    
(unless (fboundp 'jm_duplicate_1) (cl-defgeneric jm_duplicate_1 (this p1)))
(cl-defmethod jm_duplicate_1 ((this CanvasJPanel) l_event)
  (let (l_treeNode l_graphicItem)
    (cl-block jreturn
        (setf l_treeNode (jm_getTreeNode_0 l_event))
        (setf l_graphicItem (jm_get_1 (jm_getGraphicItemHashMap_0 this) l_treeNode))
        (if (not (null l_graphicItem))
            (progn
            (jm_duplicateGraphicItem_1 this l_graphicItem)
            (jm_updateTree_0 (JR.lexicalField this 'f_workAreaJTreeJPanel))
            (jm_expand_0 (JR.lexicalField this 'f_workAreaJTreeJPanel))
            (jm_repaint_0 (JR.lexicalField this 'f_workAreaJTreeJPanel)))))))

    
(unless (fboundp 'jm_rotate_1) (cl-defgeneric jm_rotate_1 (this p1)))
(cl-defmethod jm_rotate_1 ((this CanvasJPanel) l_event)
  (let (l_treeNode l_graphicItem)
    (cl-block jreturn
        (setf l_treeNode (jm_getTreeNode_0 l_event))
        (setf l_graphicItem (jm_get_1 (jm_getGraphicItemHashMap_0 this) l_treeNode))
        (if (not (null l_graphicItem))
            (progn
            (jm_addAngle_1 l_graphicItem (jm_getAngle_0 l_event)))))))

    
(unless (fboundp 'jm_getCanvasDimension_0) (cl-defgeneric jm_getCanvasDimension_0 (this)))
(cl-defmethod jm_getCanvasDimension_0 ((this CanvasJPanel))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_canvasDimension)))))

    
(unless (fboundp 'jm_setCanvasDimension_1) (cl-defgeneric jm_setCanvasDimension_1 (this p1)))
(cl-defmethod jm_setCanvasDimension_1 ((this CanvasJPanel) l_canvasDimension)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_canvasDimension) l_canvasDimension))))

    
(unless (fboundp 'jm_getGrid_0) (cl-defgeneric jm_getGrid_0 (this)))
(cl-defmethod jm_getGrid_0 ((this CanvasJPanel))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_grid)))))
(JR.inheritStatics "CanvasJPanel" "JPanel")
(JR.inheritStatics "CanvasJPanel" "MouseListener")
(JR.inheritStatics "CanvasJPanel" "MouseMotionListener")
(JR.inheritStatics "CanvasJPanel" "KeyListener")
(JR.inheritStatics "CanvasJPanel" "MyGraphicItemEventListener")


(JR.classPackage "CanvasJPanel" "org.allbinary.graphics.j2me.workarea.canvas")

