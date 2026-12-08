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

(defclass CanvasDom (JObject)
  ((f_graphicsStrings :initform nil)
   (f_graphicItemHashMap :initform nil)
   (f_angle :initform 0.0)
   (f_dimension :initform nil)
   (f_grid :initform nil)))

(defvar CanvasDom.jcell_FRAME :jnone)
(defun CanvasDom.jstatic_FRAME ()
  (when (eq CanvasDom.jcell_FRAME :jnone) (setq CanvasDom.jcell_FRAME nil) (setq CanvasDom.jcell_FRAME "frame"))
  CanvasDom.jcell_FRAME)
(defun CanvasDom.jset_FRAME (value) (setq CanvasDom.jcell_FRAME value))
(gv-define-simple-setter CanvasDom.jstatic_FRAME CanvasDom.jset_FRAME)

(defvar CanvasDom.jcell_ROTATE :jnone)
(defun CanvasDom.jstatic_ROTATE ()
  (when (eq CanvasDom.jcell_ROTATE :jnone) (setq CanvasDom.jcell_ROTATE nil) (setq CanvasDom.jcell_ROTATE "rotate"))
  CanvasDom.jcell_ROTATE)
(defun CanvasDom.jset_ROTATE (value) (setq CanvasDom.jcell_ROTATE value))
(gv-define-simple-setter CanvasDom.jstatic_ROTATE CanvasDom.jset_ROTATE)

(defvar CanvasDom.jcell_SIZE :jnone)
(defun CanvasDom.jstatic_SIZE ()
  (when (eq CanvasDom.jcell_SIZE :jnone) (setq CanvasDom.jcell_SIZE nil) (setq CanvasDom.jcell_SIZE "size"))
  CanvasDom.jcell_SIZE)
(defun CanvasDom.jset_SIZE (value) (setq CanvasDom.jcell_SIZE value))
(gv-define-simple-setter CanvasDom.jstatic_SIZE CanvasDom.jset_SIZE)

(defvar CanvasDom.jcell_X :jnone)
(defun CanvasDom.jstatic_X ()
  (when (eq CanvasDom.jcell_X :jnone) (setq CanvasDom.jcell_X nil) (setq CanvasDom.jcell_X "X"))
  CanvasDom.jcell_X)
(defun CanvasDom.jset_X (value) (setq CanvasDom.jcell_X value))
(gv-define-simple-setter CanvasDom.jstatic_X CanvasDom.jset_X)

(defvar CanvasDom.jcell_Y :jnone)
(defun CanvasDom.jstatic_Y ()
  (when (eq CanvasDom.jcell_Y :jnone) (setq CanvasDom.jcell_Y nil) (setq CanvasDom.jcell_Y "Y"))
  CanvasDom.jcell_Y)
(defun CanvasDom.jset_Y (value) (setq CanvasDom.jcell_Y value))
(gv-define-simple-setter CanvasDom.jstatic_Y CanvasDom.jset_Y)

(defvar CanvasDom.jcell_ZOOM :jnone)
(defun CanvasDom.jstatic_ZOOM ()
  (when (eq CanvasDom.jcell_ZOOM :jnone) (setq CanvasDom.jcell_ZOOM nil) (setq CanvasDom.jcell_ZOOM "zoom"))
  CanvasDom.jcell_ZOOM)
(defun CanvasDom.jset_ZOOM (value) (setq CanvasDom.jcell_ZOOM value))
(gv-define-simple-setter CanvasDom.jstatic_ZOOM CanvasDom.jset_ZOOM)

(defvar CanvasDom.jcell_GRID :jnone)
(defun CanvasDom.jstatic_GRID ()
  (when (eq CanvasDom.jcell_GRID :jnone) (setq CanvasDom.jcell_GRID nil) (setq CanvasDom.jcell_GRID "grid"))
  CanvasDom.jcell_GRID)
(defun CanvasDom.jset_GRID (value) (setq CanvasDom.jcell_GRID value))
(gv-define-simple-setter CanvasDom.jstatic_GRID CanvasDom.jset_GRID)

(defvar CanvasDom.jcell_ENABLED :jnone)
(defun CanvasDom.jstatic_ENABLED ()
  (when (eq CanvasDom.jcell_ENABLED :jnone) (setq CanvasDom.jcell_ENABLED nil) (setq CanvasDom.jcell_ENABLED "enabled"))
  CanvasDom.jcell_ENABLED)
(defun CanvasDom.jset_ENABLED (value) (setq CanvasDom.jcell_ENABLED value))
(gv-define-simple-setter CanvasDom.jstatic_ENABLED CanvasDom.jset_ENABLED)

(defvar CanvasDom.jcell_POSSIBLE :jnone)
(defun CanvasDom.jstatic_POSSIBLE ()
  (when (eq CanvasDom.jcell_POSSIBLE :jnone) (setq CanvasDom.jcell_POSSIBLE nil) (setq CanvasDom.jcell_POSSIBLE "possible"))
  CanvasDom.jcell_POSSIBLE)
(defun CanvasDom.jset_POSSIBLE (value) (setq CanvasDom.jcell_POSSIBLE value))
(gv-define-simple-setter CanvasDom.jstatic_POSSIBLE CanvasDom.jset_POSSIBLE)

(defvar CanvasDom.jcell_GRAPHICITEMS :jnone)
(defun CanvasDom.jstatic_GRAPHICITEMS ()
  (when (eq CanvasDom.jcell_GRAPHICITEMS :jnone) (setq CanvasDom.jcell_GRAPHICITEMS nil) (setq CanvasDom.jcell_GRAPHICITEMS "graphicItems"))
  CanvasDom.jcell_GRAPHICITEMS)
(defun CanvasDom.jset_GRAPHICITEMS (value) (setq CanvasDom.jcell_GRAPHICITEMS value))
(gv-define-simple-setter CanvasDom.jstatic_GRAPHICITEMS CanvasDom.jset_GRAPHICITEMS)

(defvar CanvasDom.jcell_REAL_SIZE :jnone)
(defun CanvasDom.jstatic_REAL_SIZE ()
  (when (eq CanvasDom.jcell_REAL_SIZE :jnone) (setq CanvasDom.jcell_REAL_SIZE nil) (setq CanvasDom.jcell_REAL_SIZE "realSize"))
  CanvasDom.jcell_REAL_SIZE)
(defun CanvasDom.jset_REAL_SIZE (value) (setq CanvasDom.jcell_REAL_SIZE value))
(gv-define-simple-setter CanvasDom.jstatic_REAL_SIZE CanvasDom.jset_REAL_SIZE)

    
(defun CanvasDom.jnew_1 (l_canvasNode)
  (let ((this (make-instance 'CanvasDom)))
    (CanvasDom.jinit_1 this l_canvasNode)
    this))

(defun CanvasDom.jinit_1 (this l_canvasNode)
  (JR.overload (list
    (list (function CanvasDom.jinit_1__1) (list "?" "L:Node"))
    (list (function CanvasDom.jinit_1__2) (list "?" "L:CanvasJPanel"))) this l_canvasNode))

(defun CanvasDom.jinit_1__1 (this l_canvasNode)
    (setf (slot-value this 'f_graphicsStrings) (GraphicsStrings.jm_getInstance_0))
    
    
    
    
  (let (l_name l_angleNode l_angleTextNode l_angle l_sizeNode l_xNode l_xTextNode l_x l_yNode l_yTextNode l_y l_zoomNode l_zoomTextNode l_gridNode l_gridSizeNode l_gridXNode l_gridXTextNode l_gridX l_gridYNode l_gridYTextNode l_gridY l_enableNode l_enableTextNode l_possibleNode l_possibleTextNode l_graphicItemNodeList)
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_grid) (Grid.jnew_0))
        (setf (slot-value (JR.lexicalField this 'f_grid) 'f_grid) (jm_createXY_2 (PointFactory.jm_getInstance_0) 0 0))
        (setf (JR.lexicalField this 'f_dimension) (IntegerDimension.jnew_2 0 0))
        (setf l_name (jm_getNodeName_0 l_canvasNode))
        (if (= (JR.compareTo l_name (CanvasDom.jstatic_FRAME)) 0)
            (progn
            (setf (JR.lexicalField this 'f_graphicItemHashMap) (jm_createHashMap_0 (StdUtil.jm_getInstance_0)))
            (setf l_angleNode (jm_searchNodeList_2 (DomHelper.jm_getInstance_0) (CanvasDom.jstatic_ROTATE) (jm_getChildNodes_0 l_canvasNode)))
            (setf l_angleTextNode (jm_getFirstChild_0 l_angleNode))
            (setf l_angle (jm_doubleValue_0 (jm_getNodeValue_0 l_angleTextNode)))
            (jm_setAngle_1 this l_angle)
            (setf l_sizeNode (jm_searchNodeList_2 (DomHelper.jm_getInstance_0) (CanvasDom.jstatic_SIZE) (jm_getChildNodes_0 l_canvasNode)))
            (setf l_xNode (jm_searchNodeList_2 (DomHelper.jm_getInstance_0) (CanvasDom.jstatic_X) (jm_getChildNodes_0 l_sizeNode)))
            (setf l_xTextNode (jm_getFirstChild_0 l_xNode))
            (setf l_x (jm_intValue_0 (jm_getNodeValue_0 l_xTextNode)))
            (setf l_yNode (jm_searchNodeList_2 (DomHelper.jm_getInstance_0) (CanvasDom.jstatic_Y) (jm_getChildNodes_0 l_sizeNode)))
            (setf l_yTextNode (jm_getFirstChild_0 l_yNode))
            (setf l_y (jm_intValue_0 (jm_getNodeValue_0 l_yTextNode)))
            (jm_setWorkArea_2 this l_x l_y)
            (setf l_zoomNode (jm_searchNodeList_2 (DomHelper.jm_getInstance_0) (CanvasDom.jstatic_ZOOM) (jm_getChildNodes_0 l_canvasNode)))
            (setf l_zoomTextNode (jm_getFirstChild_0 l_zoomNode))
            (jm_setZoom_1 (JR.lexicalField this 'f_grid) (jm_intValue_0 (jm_getNodeValue_0 l_zoomTextNode)))
            (setf l_gridNode (jm_searchNodeList_2 (DomHelper.jm_getInstance_0) (CanvasDom.jstatic_GRID) (jm_getChildNodes_0 l_canvasNode)))
            (setf l_gridSizeNode (jm_searchNodeList_2 (DomHelper.jm_getInstance_0) (CanvasDom.jstatic_SIZE) (jm_getChildNodes_0 l_gridNode)))
            (setf l_gridXNode (jm_searchNodeList_2 (DomHelper.jm_getInstance_0) (CanvasDom.jstatic_X) (jm_getChildNodes_0 l_gridSizeNode)))
            (setf l_gridXTextNode (jm_getFirstChild_0 l_gridXNode))
            (setf l_gridX (jm_intValue_0 (jm_getNodeValue_0 l_gridXTextNode)))
            (setf l_gridYNode (jm_searchNodeList_2 (DomHelper.jm_getInstance_0) (CanvasDom.jstatic_Y) (jm_getChildNodes_0 l_gridSizeNode)))
            (setf l_gridYTextNode (jm_getFirstChild_0 l_gridYNode))
            (setf l_gridY (jm_intValue_0 (jm_getNodeValue_0 l_gridYTextNode)))
            (jm_setGrid_2 this l_gridX l_gridY)
            (setf l_enableNode (jm_searchNodeList_2 (DomHelper.jm_getInstance_0) (CanvasDom.jstatic_ENABLED) (jm_getChildNodes_0 l_gridNode)))
            (setf l_enableTextNode (jm_getFirstChild_0 l_enableNode))
            (jm_showGrid_1 (JR.lexicalField this 'f_grid) (jm_booleanValue_0 (jm_getNodeValue_0 l_enableTextNode)))
            (setf l_possibleNode (jm_searchNodeList_2 (DomHelper.jm_getInstance_0) (CanvasDom.jstatic_POSSIBLE) (jm_getChildNodes_0 l_gridNode)))
            (setf l_possibleTextNode (jm_getFirstChild_0 l_possibleNode))
            (setf (slot-value (JR.lexicalField this 'f_grid) 'f_isGridPossible) (jm_booleanValue_0 (jm_getNodeValue_0 l_possibleTextNode)))
            (setf l_graphicItemNodeList (jm_getChildrenWithoutTextNodes_2 (DomHelper.jm_getInstance_0) (CanvasDom.jstatic_GRAPHICITEMS) (jm_getChildNodes_0 l_canvasNode)))
            (if (not (null l_graphicItemNodeList))
                (progn
                (setf (JR.lexicalField this 'f_graphicItemHashMap) (jm_getInstance_1 (GraphicItemFactory.jm_getInstance_0) l_graphicItemNodeList)))))
            (progn
            (JR.throw (JR.newException "Exception" (JR.concat "Frame Element Not Found but Found: " l_name)))))))
  this)

    
(defun CanvasDom.jinit_1__2 (this l_canvasJPanel)
    (setf (slot-value this 'f_graphicsStrings) (GraphicsStrings.jm_getInstance_0))
    
    
    
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_angle) (jm_getAngle_0 l_canvasJPanel))
        (setf (JR.lexicalField this 'f_graphicItemHashMap) (jm_getGraphicItemHashMap_0 l_canvasJPanel))
        (setf (JR.lexicalField this 'f_dimension) (jm_getCanvasDimension_0 l_canvasJPanel))
        (setf (JR.lexicalField this 'f_grid) (Grid.jnew_1 (jm_getGrid_0 l_canvasJPanel)))
        (setf (JR.lexicalField this 'f_angle) (jm_getAngle_0 l_canvasJPanel))))
  this)

    
(unless (fboundp 'jm_getAngle_0) (cl-defgeneric jm_getAngle_0 (this)))
(cl-defmethod jm_getAngle_0 ((this CanvasDom))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_angle)))))

    
(unless (fboundp 'jm_getGraphicItemHashMap_0) (cl-defgeneric jm_getGraphicItemHashMap_0 (this)))
(cl-defmethod jm_getGraphicItemHashMap_0 ((this CanvasDom))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_graphicItemHashMap)))))

    
(unless (fboundp 'jm_setAngle_1) (cl-defgeneric jm_setAngle_1 (this p1)))
(cl-defmethod jm_setAngle_1 ((this CanvasDom) l_angle)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_angle) l_angle))))

    
(unless (fboundp 'jm_setWorkArea_2) (cl-defgeneric jm_setWorkArea_2 (this p1 p2)))
(cl-defmethod jm_setWorkArea_2 ((this CanvasDom) l_x l_y)
  (let ()
    (cl-block jreturn
        (jm_setDimension_1 this (IntegerDimension.jnew_2 l_x l_y)))))

    
(unless (fboundp 'jm_setGrid_2) (cl-defgeneric jm_setGrid_2 (this p1 p2)))
(cl-defmethod jm_setGrid_2 ((this CanvasDom) l_gridX l_gridY)
  (let ()
    (cl-block jreturn
        (setf (slot-value (JR.lexicalField this 'f_grid) 'f_grid) (jm_createXY_2 (PointFactory.jm_getInstance_0) l_gridX l_gridY)))))

    
(unless (fboundp 'jm_getPointNode_2) (cl-defgeneric jm_getPointNode_2 (this p1 p2)))
(cl-defmethod jm_getPointNode_2 ((this CanvasDom) l_point l_pointName)
  (let (l_document l_pointNode l_xNode l_xTextNode l_yNode l_yTextNode)
    (cl-block jreturn
        (setf l_document (WorkAreaJPanel.jm_getDocument_0))
        (setf l_pointNode (jm_createElement_1 l_document l_pointName))
        (setf l_xNode (jm_createElement_1 l_document (CanvasDom.jstatic_X)))
        (setf l_xTextNode (jm_createTextNode_1 l_document (JR.str (jm_getX_0 l_point))))
        (jm_appendChild_1 l_xNode l_xTextNode)
        (setf l_yNode (jm_createElement_1 l_document (CanvasDom.jstatic_Y)))
        (setf l_yTextNode (jm_createTextNode_1 l_document (JR.str (jm_getY_0 l_point))))
        (jm_appendChild_1 l_yNode l_yTextNode)
        (jm_appendChild_1 l_pointNode l_xNode)
        (jm_appendChild_1 l_pointNode l_yNode)
        (cl-return-from jreturn l_pointNode))))

    
(unless (fboundp 'jm_toDom_0) (cl-defgeneric jm_toDom_0 (this)))
(cl-defmethod jm_toDom_0 ((this CanvasDom))
  (let (l_document l_frameNode l_angleNode l_angleTextNode l_sizeNode l_zoomNode l_zoomTextNode l_gridNode l_gridSizeNode l_enableNode l_enableTextNode l_possibleNode l_possibleTextNode l_realSizeNode l_vectorCenterGenerator l_widthNode l_widthTextNode l_heightNode l_heightTextNode l_graphicItemNode l_graphicItemArray l_size l_item l_index)
    (cl-block jreturn
        (setf l_document (WorkAreaJPanel.jm_getDocument_0))
        (setf l_frameNode (jm_createElement_1 l_document (CanvasDom.jstatic_FRAME)))
        (setf l_angleNode (jm_createElement_1 l_document (CanvasDom.jstatic_ROTATE)))
        (setf l_angleTextNode (jm_createTextNode_1 l_document (jm_toString_0 (jm_getAngle_0 this))))
        (jm_appendChild_1 l_angleNode l_angleTextNode)
        (setf l_sizeNode (jm_getPointNode_2 this (jm_createXY_2 (PointFactory.jm_getInstance_0) (jm_getWidth_0 (jm_getDimension_0 this)) (jm_getHeight_0 (jm_getDimension_0 this))) (CanvasDom.jstatic_SIZE)))
        (setf l_zoomNode (jm_createElement_1 l_document (CanvasDom.jstatic_ZOOM)))
        (setf l_zoomTextNode (jm_createTextNode_1 l_document (jm_toString_0 (jm_getZoom_0 (jm_getGrid_0 this)))))
        (jm_appendChild_1 l_zoomNode l_zoomTextNode)
        (setf l_gridNode (jm_createElement_1 l_document (CanvasDom.jstatic_GRID)))
        (setf l_gridSizeNode (jm_getPointNode_2 this (slot-value (jm_getGrid_0 this) 'f_grid) (CanvasDom.jstatic_SIZE)))
        (jm_appendChild_1 l_gridNode l_gridSizeNode)
        (setf l_enableNode (jm_createElement_1 l_document (CanvasDom.jstatic_ENABLED)))
        (setf l_enableTextNode (jm_createTextNode_1 l_document (if (jm_isGridOn_0 (jm_getGrid_0 this)) "true" "false")))
        (jm_appendChild_1 l_enableNode l_enableTextNode)
        (jm_appendChild_1 l_gridNode l_enableNode)
        (setf l_possibleNode (jm_createElement_1 l_document (CanvasDom.jstatic_POSSIBLE)))
        (setf l_possibleTextNode (jm_createTextNode_1 l_document (if (jm_isGridPossible_0 (jm_getGrid_0 this)) "true" "false")))
        (jm_appendChild_1 l_possibleNode l_possibleTextNode)
        (jm_appendChild_1 l_gridNode l_possibleNode)
        (setf l_realSizeNode (jm_createElement_1 l_document (CanvasDom.jstatic_REAL_SIZE)))
        (setf l_vectorCenterGenerator (VectorCenterGenerator.jnew_0))
        (jm_calculate_1 l_vectorCenterGenerator (jm_getGraphicItemHashMap_0 this))
        (setf l_widthNode (jm_createElement_1 l_document (slot-value (JR.lexicalField this 'f_graphicsStrings) 'f_WIDTH)))
        (setf l_widthTextNode (jm_createTextNode_1 l_document (JR.str (jm_getWidth_0 l_vectorCenterGenerator))))
        (jm_appendChild_1 l_widthNode l_widthTextNode)
        (jm_appendChild_1 l_realSizeNode l_widthNode)
        (setf l_heightNode (jm_createElement_1 l_document (slot-value (JR.lexicalField this 'f_graphicsStrings) 'f_HEIGHT)))
        (setf l_heightTextNode (jm_createTextNode_1 l_document (JR.str (jm_getHeight_0 l_vectorCenterGenerator))))
        (jm_appendChild_1 l_heightNode l_heightTextNode)
        (jm_appendChild_1 l_realSizeNode l_heightNode)
        (jm_appendChild_1 l_frameNode l_angleNode)
        (jm_appendChild_1 l_frameNode l_sizeNode)
        (jm_appendChild_1 l_frameNode l_zoomNode)
        (jm_appendChild_1 l_frameNode l_gridNode)
        (jm_appendChild_1 l_frameNode l_realSizeNode)
        (setf l_graphicItemNode (jm_createElement_1 l_document (CanvasDom.jstatic_GRAPHICITEMS)))
        (setf l_graphicItemArray (jm_toArray_0 (jm_keySet_0 (jm_getGraphicItemHashMap_0 this))))
        (setf l_size (length l_graphicItemArray))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_item (jm_get_1 (JR.lexicalField this 'f_graphicItemHashMap) (aref l_graphicItemArray l_index)))
            (if (eq (jm_getName_0 l_item) (LinesGraphicItem.jm_getStaticName_0))
                (progn
                (if (jm_isValid_0 l_item)
                    (progn
                    (jm_appendChild_1 l_graphicItemNode (jm_toDom_1 l_item this)))))))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (jm_appendChild_1 l_frameNode l_graphicItemNode)
        (cl-return-from jreturn l_frameNode))))

    
(unless (fboundp 'jm_getDimension_0) (cl-defgeneric jm_getDimension_0 (this)))
(cl-defmethod jm_getDimension_0 ((this CanvasDom))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_dimension)))))

    
(unless (fboundp 'jm_setDimension_1) (cl-defgeneric jm_setDimension_1 (this p1)))
(cl-defmethod jm_setDimension_1 ((this CanvasDom) l_dimension)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_dimension) l_dimension))))

    
(unless (fboundp 'jm_getGrid_0) (cl-defgeneric jm_getGrid_0 (this)))
(cl-defmethod jm_getGrid_0 ((this CanvasDom))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_grid)))))


(JR.classPackage "CanvasDom" "org.allbinary.graphics.j2me.workarea.canvas")

