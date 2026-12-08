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
;;;; package org.allbinary.graphics.j2me.workarea.tools

(defclass LinesGraphicItem (JObject)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)
   (f_gameInputStrings :initform nil)
   (f_treeNode :initform nil)
   (f_pointTreeNodeVector :initform nil)
   (f_currentMousePoint :initform nil)
   (f_fulcrumPoint :initform nil)
   (f_active :initform nil)
   (f_theta :initform 0.0)
   (f_color :initform nil)
   (f_points :initform nil)))

(JR.registerInterfaces (quote LinesGraphicItem) (quote (GraphicItemInterface )))

(defvar LinesGraphicItem.jcell_RECT :jnone)
(defun LinesGraphicItem.jstatic_RECT ()
  (when (eq LinesGraphicItem.jcell_RECT :jnone) (setq LinesGraphicItem.jcell_RECT nil) (setq LinesGraphicItem.jcell_RECT "rect"))
  LinesGraphicItem.jcell_RECT)
(defun LinesGraphicItem.jset_RECT (value) (setq LinesGraphicItem.jcell_RECT value))
(gv-define-simple-setter LinesGraphicItem.jstatic_RECT LinesGraphicItem.jset_RECT)

(defvar LinesGraphicItem.jcell_ARC :jnone)
(defun LinesGraphicItem.jstatic_ARC ()
  (when (eq LinesGraphicItem.jcell_ARC :jnone) (setq LinesGraphicItem.jcell_ARC nil) (setq LinesGraphicItem.jcell_ARC "arc"))
  LinesGraphicItem.jcell_ARC)
(defun LinesGraphicItem.jset_ARC (value) (setq LinesGraphicItem.jcell_ARC value))
(gv-define-simple-setter LinesGraphicItem.jstatic_ARC LinesGraphicItem.jset_ARC)

(defvar LinesGraphicItem.jcell_STRING :jnone)
(defun LinesGraphicItem.jstatic_STRING ()
  (when (eq LinesGraphicItem.jcell_STRING :jnone) (setq LinesGraphicItem.jcell_STRING nil) (setq LinesGraphicItem.jcell_STRING "string"))
  LinesGraphicItem.jcell_STRING)
(defun LinesGraphicItem.jset_STRING (value) (setq LinesGraphicItem.jcell_STRING value))
(gv-define-simple-setter LinesGraphicItem.jstatic_STRING LinesGraphicItem.jset_STRING)

(defvar LinesGraphicItem.jcell_CHAR :jnone)
(defun LinesGraphicItem.jstatic_CHAR ()
  (when (eq LinesGraphicItem.jcell_CHAR :jnone) (setq LinesGraphicItem.jcell_CHAR nil) (setq LinesGraphicItem.jcell_CHAR "char"))
  LinesGraphicItem.jcell_CHAR)
(defun LinesGraphicItem.jset_CHAR (value) (setq LinesGraphicItem.jcell_CHAR value))
(gv-define-simple-setter LinesGraphicItem.jstatic_CHAR LinesGraphicItem.jset_CHAR)

(defvar LinesGraphicItem.jcell_IMAGE :jnone)
(defun LinesGraphicItem.jstatic_IMAGE ()
  (when (eq LinesGraphicItem.jcell_IMAGE :jnone) (setq LinesGraphicItem.jcell_IMAGE nil) (setq LinesGraphicItem.jcell_IMAGE "image"))
  LinesGraphicItem.jcell_IMAGE)
(defun LinesGraphicItem.jset_IMAGE (value) (setq LinesGraphicItem.jcell_IMAGE value))
(gv-define-simple-setter LinesGraphicItem.jstatic_IMAGE LinesGraphicItem.jset_IMAGE)

(defvar LinesGraphicItem.jcell_item :jnone)
(defun LinesGraphicItem.jstatic_item ()
  (when (eq LinesGraphicItem.jcell_item :jnone) (setq LinesGraphicItem.jcell_item 0) (setq LinesGraphicItem.jcell_item 0))
  LinesGraphicItem.jcell_item)
(defun LinesGraphicItem.jset_item (value) (setq LinesGraphicItem.jcell_item value))
(gv-define-simple-setter LinesGraphicItem.jstatic_item LinesGraphicItem.jset_item)

(defvar LinesGraphicItem.jcell_NAME :jnone)
(defun LinesGraphicItem.jstatic_NAME ()
  (when (eq LinesGraphicItem.jcell_NAME :jnone) (setq LinesGraphicItem.jcell_NAME nil) (setq LinesGraphicItem.jcell_NAME "Line Tool"))
  LinesGraphicItem.jcell_NAME)
(defun LinesGraphicItem.jset_NAME (value) (setq LinesGraphicItem.jcell_NAME value))
(gv-define-simple-setter LinesGraphicItem.jstatic_NAME LinesGraphicItem.jset_NAME)

    
(defun LinesGraphicItem.jnew_0 ()
  (let ((this (make-instance 'LinesGraphicItem)))
    (LinesGraphicItem.jinit_0 this)
    this))

(defun LinesGraphicItem.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    (setf (slot-value this 'f_gameInputStrings) (GameInputStrings.jm_getInstance_0))
    
    
    
    
    (setf (slot-value this 'f_active) nil)
    (setf (slot-value this 'f_theta) 0.0)
    (setf (slot-value this 'f_color) (Color.jnew_1 (jm_intValue_0 (slot-value (BasicColorFactory.jm_getInstance_0) 'f_WHITE))))
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_points) (Points.jnew_0))
        (condition-case jcaught (progn
            (jm_init_0 this)
            (setf (JR.lexicalField this 'f_active) t)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR) l_e))) (t (signal (car jcaught) (cdr jcaught))))))))
  this)

    
(defun LinesGraphicItem.jnew_1 (l_linesNode)
  (let ((this (make-instance 'LinesGraphicItem)))
    (LinesGraphicItem.jinit_1 this l_linesNode)
    this))

(defun LinesGraphicItem.jinit_1 (this l_linesNode)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    (setf (slot-value this 'f_gameInputStrings) (GameInputStrings.jm_getInstance_0))
    
    
    
    
    (setf (slot-value this 'f_active) nil)
    (setf (slot-value this 'f_theta) 0.0)
    (setf (slot-value this 'f_color) (Color.jnew_1 (jm_intValue_0 (slot-value (BasicColorFactory.jm_getInstance_0) 'f_WHITE))))
    
  (let (l_lineNodes l_numberOfLines l_lineNode l_pointNodes l_pointOneNode l_pointTwoNode l_index)
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_points) (Points.jnew_0))
        (jm_init_0 this)
        (setf (JR.lexicalField this 'f_active) nil)
        (setf l_lineNodes (jm_getWithoutTextNodes_1 (DomHelper.jm_getInstance_0) (jm_getChildNodes_0 l_linesNode)))
        (setf l_numberOfLines (jm_size_0 l_lineNodes))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_numberOfLines)
                (cl-block jcontinue
            (setf l_lineNode (jm_get_1 l_lineNodes l_index))
            (setf l_pointNodes (jm_getWithoutTextNodes_1 (DomHelper.jm_getInstance_0) (jm_getChildNodes_0 l_lineNode)))
            (setf l_pointOneNode (jm_searchNodeList_2 (DomHelper.jm_getInstance_0) (slot-value (PointsDomUtil.jm_getInstance_0) 'f_POINTONE) l_pointNodes))
            (jm_addPoint_1 this (jm_getChildNodes_0 l_pointOneNode))
            (if (= l_index (JR.i32 (- l_numberOfLines 1)))
                (progn
                (setf l_pointTwoNode (jm_searchNodeList_2 (DomHelper.jm_getInstance_0) (slot-value (PointsDomUtil.jm_getInstance_0) 'f_POINTTWO) l_pointNodes))
                (jm_addPoint_1 this (jm_getChildNodes_0 l_pointTwoNode)))))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (if (= l_numberOfLines 0)
            (progn
            (JR.throw (JR.newException "Exception" "Lines node does not contain a line"))))))
  this)

    
(unless (fboundp 'jm_init_0) (cl-defgeneric jm_init_0 (this)))
(cl-defmethod jm_init_0 ((this LinesGraphicItem))
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_treeNode) (DefaultMutableTreeNode.jnew_1 (JR.concat (slot-value (PointsDomUtil.jm_getInstance_0) 'f_LINES) (JR.str (LinesGraphicItem.jstatic_item)))))
        (setf (LinesGraphicItem.jstatic_item) (JR.i32 (+ (LinesGraphicItem.jstatic_item) 1)))
        (jm_init_0 (JR.lexicalField this 'f_points))
        (setf (JR.lexicalField this 'f_pointTreeNodeVector) (BasicArrayListD.jnew_0))
        (setf (JR.lexicalField this 'f_fulcrumPoint) (jm_createXY_2 (PointFactory.jm_getInstance_0) 0 0)))))

    
(unless (fboundp 'jm_translate_2) (cl-defgeneric jm_translate_2 (this p1 p2)))
(cl-defmethod jm_translate_2 ((this LinesGraphicItem) l_x l_y)
  (let (l_basicGraphicsPipeline)
    (cl-block jreturn
        (jm_setStatus_1 (StatusFactory.jm_getInstance_0) (JR.concat "Translating: " (JR.str (jm_getPoints_0 (JR.lexicalField this 'f_points)))))
        (setf l_basicGraphicsPipeline (BasicGraphicsPipeline.jnew_1 (jm_getPoints_0 (JR.lexicalField this 'f_points))))
        (jm_translate_2 l_basicGraphicsPipeline l_x l_y)
        (setf (JR.lexicalField this 'f_points) (Points.jnew_0))
        (jm_addPoints_1 (JR.lexicalField this 'f_points) (jm_getMatrix_0 l_basicGraphicsPipeline)))))

    
(unless (fboundp 'jm_setRotate_1) (cl-defgeneric jm_setRotate_1 (this p1)))
(cl-defmethod jm_setRotate_1 ((this LinesGraphicItem) l_theta)
  (let ()
    (cl-block jreturn
        (cl-block jbreak (while (> l_theta (* 2.0 (Math.jstatic_PI)))
                (cl-block jcontinue
            (setf l_theta (- l_theta (* 2.0 (Math.jstatic_PI)))))))
        (cl-block jbreak (while (< l_theta 0.0)
                (cl-block jcontinue
            (setf l_theta (+ l_theta (* 2.0 (Math.jstatic_PI)))))))
        (setf (JR.lexicalField this 'f_theta) l_theta))))

    
(unless (fboundp 'jm_addRotate_1) (cl-defgeneric jm_addRotate_1 (this p1)))
(cl-defmethod jm_addRotate_1 ((this LinesGraphicItem) l_theta)
  (let ()
    (cl-block jreturn
        (jm_setRotate_1 this (+ (JR.lexicalField this 'f_theta) l_theta)))))

    
(unless (fboundp 'jm_setAngle_1) (cl-defgeneric jm_setAngle_1 (this p1)))
(cl-defmethod jm_setAngle_1 ((this LinesGraphicItem) l_angle)
  (let ()
    (cl-block jreturn
        (jm_setRotate_1 this (JR.math_toRadians l_angle)))))

    
(unless (fboundp 'jm_addAngle_1) (cl-defgeneric jm_addAngle_1 (this p1)))
(cl-defmethod jm_addAngle_1 ((this LinesGraphicItem) l_angle)
  (let ()
    (cl-block jreturn
        (jm_setRotate_1 this (+ (JR.lexicalField this 'f_theta) (JR.math_toRadians l_angle))))))

    
(unless (fboundp 'jm_getTreeNode_0) (cl-defgeneric jm_getTreeNode_0 (this)))
(cl-defmethod jm_getTreeNode_0 ((this LinesGraphicItem))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_treeNode)))))

    
(unless (fboundp 'jm_getName_0) (cl-defgeneric jm_getName_0 (this)))
(cl-defmethod jm_getName_0 ((this LinesGraphicItem))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (LinesGraphicItem.jstatic_NAME)))))

    
(defun LinesGraphicItem.jm_getStaticName_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (LinesGraphicItem.jstatic_NAME)))))

    
(JR.defmethod jm_addPoint_1 ((this LinesGraphicItem) l_pointNodes)
  (JR.overload (list
    (list (lambda ( l_pointNodes) 
  (let (l_list l_xNode l_xTextNode l_xInteger l_yNode l_yTextNode l_yInteger l_point)
    (cl-block jreturn
        (setf l_list (jm_getWithoutTextNodes_1 (DomHelper.jm_getInstance_0) l_pointNodes))
        (setf l_xNode (jm_searchNodeList_2 (DomHelper.jm_getInstance_0) (slot-value (PositionStrings.jm_getInstance_0) 'f_X) l_list))
        (setf l_xTextNode (jm_getFirstChild_0 l_xNode))
        (setf l_xInteger (jm_getNodeValue_0 l_xTextNode))
        (setf l_yNode (jm_searchNodeList_2 (DomHelper.jm_getInstance_0) (slot-value (PositionStrings.jm_getInstance_0) 'f_Y) l_list))
        (setf l_yTextNode (jm_getFirstChild_0 l_yNode))
        (setf l_yInteger (jm_getNodeValue_0 l_yTextNode))
        (setf l_point (jm_createXY_2 (PointFactory.jm_getInstance_0) (jm_intValue_0 l_xInteger) (jm_intValue_0 l_yInteger)))
        (jm_addPoint_1 this l_point)))) (list "L:NodeList"))
    (list (lambda ( l_point) 
  (let ()
    (cl-block jreturn
        (jm_add_1 (jm_getPoints_0 (JR.lexicalField this 'f_points)) l_point)
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 l_point) this "addPoint")
        (jm_add_1 (JR.lexicalField this 'f_pointTreeNodeVector) (DefaultMutableTreeNode.jnew_1 (jm_toString_0 l_point)))
        (jm_add_1 (JR.lexicalField this 'f_treeNode) (jm_get_1 (JR.lexicalField this 'f_pointTreeNodeVector) (JR.i32 (- (jm_size_0 (JR.lexicalField this 'f_pointTreeNodeVector)) 1))))))) (list "L:GPoint"))) l_pointNodes))

    
    
(unless (fboundp 'jm_removePoint_0) (cl-defgeneric jm_removePoint_0 (this)))
(cl-defmethod jm_removePoint_0 ((this LinesGraphicItem))
  (let (l_point l_lastPoint l_index)
    (cl-block jreturn
        (setf l_point nil)
        (if (> (jm_getSize_0 (JR.lexicalField this 'f_points)) 0)
            (progn
            (setf l_lastPoint (JR.i32 (- (jm_getSize_0 (JR.lexicalField this 'f_points)) 1)))
            (setf l_point (jm_removeAt_1 (jm_getPoints_0 (JR.lexicalField this 'f_points)) l_lastPoint))
            (setf l_index (JR.i32 (- (jm_size_0 (JR.lexicalField this 'f_pointTreeNodeVector)) 1)))
            (if (> l_index 0)
                (progn
                (jm_remove_1 (JR.lexicalField this 'f_treeNode) (jm_get_1 (JR.lexicalField this 'f_pointTreeNodeVector) l_index))
                (jm_remove_1 (JR.lexicalField this 'f_pointTreeNodeVector) l_index)))))
        (cl-return-from jreturn l_point))))

    
(unless (fboundp 'jm_isActive_0) (cl-defgeneric jm_isActive_0 (this)))
(cl-defmethod jm_isActive_0 ((this LinesGraphicItem))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_active)))))

    
(unless (fboundp 'jm_deactivate_0) (cl-defgeneric jm_deactivate_0 (this)))
(cl-defmethod jm_deactivate_0 ((this LinesGraphicItem))
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_active) nil))))

    
(unless (fboundp 'jm_activate_0) (cl-defgeneric jm_activate_0 (this)))
(cl-defmethod jm_activate_0 ((this LinesGraphicItem))
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_active) t))))

    
(unless (fboundp 'jm_duplicatePoints_1) (cl-defgeneric jm_duplicatePoints_1 (this p1)))
(cl-defmethod jm_duplicatePoints_1 ((this LinesGraphicItem) l_list)
  (let (l_size l_point l_index)
    (cl-block jreturn
        (setf l_size (jm_size_0 l_list))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_point (jm_get_1 l_list l_index))
            (if (not (null l_point))
                (progn
                (jm_add_1 (jm_getPoints_0 (JR.lexicalField this 'f_points)) (jm_createXY_2 (PointFactory.jm_getInstance_0) (jm_getX_0 l_point) (jm_getY_0 l_point)))
                (jm_add_1 (JR.lexicalField this 'f_pointTreeNodeVector) (DefaultMutableTreeNode.jnew_1 (jm_toString_0 l_point)))
                (jm_add_1 (JR.lexicalField this 'f_treeNode) (jm_get_1 (JR.lexicalField this 'f_pointTreeNodeVector) (JR.i32 (- (jm_size_0 (JR.lexicalField this 'f_pointTreeNodeVector)) 1)))))))
                (setf l_index (JR.i32 (+ l_index 1)))))))))

    
(unless (fboundp 'jm_duplicate_0) (cl-defgeneric jm_duplicate_0 (this)))
(cl-defmethod jm_duplicate_0 ((this LinesGraphicItem))
  (let (l_linesGraphicItem)
    (cl-block jreturn
        (setf l_linesGraphicItem (LinesGraphicItem.jnew_0))
        (jm_duplicatePoints_1 l_linesGraphicItem (jm_getPoints_0 (JR.lexicalField this 'f_points)))
        (jm_deactivate_0 l_linesGraphicItem)
        (cl-return-from jreturn l_linesGraphicItem))))

    
(unless (fboundp 'jm_getAngle_0) (cl-defgeneric jm_getAngle_0 (this)))
(cl-defmethod jm_getAngle_0 ((this LinesGraphicItem))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.math_toDegrees (JR.lexicalField this 'f_theta))))))

    
(unless (fboundp 'jm_setFulcrumPoint_1) (cl-defgeneric jm_setFulcrumPoint_1 (this p1)))
(cl-defmethod jm_setFulcrumPoint_1 ((this LinesGraphicItem) l_point)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_fulcrumPoint) l_point))))

    
(unless (fboundp 'jm_paint_5) (cl-defgeneric jm_paint_5 (this p1 p2 p3 p4 p5)))
(cl-defmethod jm_paint_5 ((this LinesGraphicItem) l_g l_canvasAngle l_dimension l_x l_y)
  (let (l_graphics l_tempPointVector l_size l_firstPoint l_secondPoint l_index)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_graphics l_g)
            (jm_setColor_1 l_graphics (jm_getColor_0 this))
            (jm_setStroke_1 l_graphics (BasicStroke.jnew_1 l_x))
            (if (and (jm_isActive_0 this) (not (null (JR.lexicalField this 'f_currentMousePoint))))
                (progn
                (jm_add_1 (jm_getPoints_0 (JR.lexicalField this 'f_points)) (JR.lexicalField this 'f_currentMousePoint))))
            (setf l_tempPointVector (jm_doTransforms_3 (PointsUtil.jm_getInstance_0) (jm_getPoints_0 (JR.lexicalField this 'f_points)) l_canvasAngle (jm_createXY_2 (PointFactory.jm_getInstance_0) (jm_getWidth_0 l_dimension) (jm_getHeight_0 l_dimension))))
            (if (and (jm_isActive_0 this) (not (null (JR.lexicalField this 'f_currentMousePoint))))
                (progn
                (setf (JR.lexicalField this 'f_currentMousePoint) (jm_removeAt_1 (jm_getPoints_0 (JR.lexicalField this 'f_points)) (JR.i32 (- (jm_getSize_0 (JR.lexicalField this 'f_points)) 1))))))
            (setf l_size (jm_size_0 l_tempPointVector))
            (setf l_firstPoint nil)
            (if (> l_size 0)
                (progn
                (setf l_firstPoint (jm_get_1 l_tempPointVector 0))))
            (progn
                (setf l_index 1)
                (cl-block jbreak (while (< l_index l_size)
                    (cl-block jcontinue
                (setf l_secondPoint (jm_get_1 l_tempPointVector l_index))
                (jm_drawLine_4 l_graphics (JR.i32 (- (JR.i32 (* (jm_getX_0 l_firstPoint) l_x)) (JR.idiv l_x 4))) (JR.i32 (- (JR.i32 (* (jm_getY_0 l_firstPoint) l_y)) (JR.idiv l_y 4))) (JR.i32 (- (JR.i32 (* (jm_getX_0 l_secondPoint) l_x)) (JR.idiv l_x 4))) (JR.i32 (- (JR.i32 (* (jm_getY_0 l_secondPoint) l_y)) (JR.idiv l_y 4))))
                (setf l_firstPoint l_secondPoint))
                    (setf l_index (JR.i32 (+ l_index 1))))))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "mouseMoved" l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_toDom_1) (cl-defgeneric jm_toDom_1 (this p1)))
(cl-defmethod jm_toDom_1 ((this LinesGraphicItem) l_canvasDom)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_toDom_2 (PointsDomUtil.jm_getInstance_0) l_canvasDom (jm_getPoints_0 (JR.lexicalField this 'f_points)))))))

    
(unless (fboundp 'jm_isValid_0) (cl-defgeneric jm_isValid_0 (this)))
(cl-defmethod jm_isValid_0 ((this LinesGraphicItem))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_isValid_0 (JR.lexicalField this 'f_points))))))

    
(unless (fboundp 'jm_getPointsInterface_0) (cl-defgeneric jm_getPointsInterface_0 (this)))
(cl-defmethod jm_getPointsInterface_0 ((this LinesGraphicItem))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_points)))))

    
(unless (fboundp 'jm_setPointsInterface_1) (cl-defgeneric jm_setPointsInterface_1 (this p1)))
(cl-defmethod jm_setPointsInterface_1 ((this LinesGraphicItem) l_points)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_points) l_points))))

    
(unless (fboundp 'jm_getColor_0) (cl-defgeneric jm_getColor_0 (this)))
(cl-defmethod jm_getColor_0 ((this LinesGraphicItem))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_color)))))

    
(unless (fboundp 'jm_setColor_1) (cl-defgeneric jm_setColor_1 (this p1)))
(cl-defmethod jm_setColor_1 ((this LinesGraphicItem) l_color)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_color) l_color))))

    
(unless (fboundp 'jm_mouseClicked_3) (cl-defgeneric jm_mouseClicked_3 (this p1 p2 p3)))
(cl-defmethod jm_mouseClicked_3 ((this LinesGraphicItem) l_mouseEvent l_x l_y)
  (let (l_mousePoint l_point)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_mousePoint (jm_createXY_2 (PointFactory.jm_getInstance_0) (slot-value (jm_getPoint_0 l_mouseEvent) 'f_x) (slot-value (jm_getPoint_0 l_mouseEvent) 'f_y)))
            (if (eq (logand (jm_getModifiers_0 l_mouseEvent) (slot-value l_mouseEvent 'f_BUTTON1_MASK)) (slot-value l_mouseEvent 'f_BUTTON1_MASK))
                (progn
                (setf l_point (jm_createXY_2 (PointFactory.jm_getInstance_0) (JR.idiv (jm_getX_0 l_mousePoint) l_x) (JR.idiv (jm_getY_0 l_mousePoint) l_y)))
                (jm_setStatus_1 (StatusFactory.jm_getInstance_0) (JR.concat "Line Point Added: " (jm_toString_0 l_point)))
                (jm_addPoint_1 this l_point))
                (if (eq (logand (jm_getModifiers_0 l_mouseEvent) (slot-value l_mouseEvent 'f_BUTTON3_MASK)) (slot-value l_mouseEvent 'f_BUTTON3_MASK))
                (progn
                (jm_setStatus_1 (StatusFactory.jm_getInstance_0) "Line Point Removed")
                (jm_removePoint_0 this))))
            (setf (JR.lexicalField this 'f_currentMousePoint) l_mousePoint)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "mouseMoved" l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_mouseEntered_1) (cl-defgeneric jm_mouseEntered_1 (this p1)))
(cl-defmethod jm_mouseEntered_1 ((this LinesGraphicItem) l_mouseEvent)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_mouseExited_1) (cl-defgeneric jm_mouseExited_1 (this p1)))
(cl-defmethod jm_mouseExited_1 ((this LinesGraphicItem) l_mouseEvent)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_mousePressed_3) (cl-defgeneric jm_mousePressed_3 (this p1 p2 p3)))
(cl-defmethod jm_mousePressed_3 ((this LinesGraphicItem) l_mouseEvent l_xPixelsPerCell l_yPixelsPerCell)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_mouseReleased_3) (cl-defgeneric jm_mouseReleased_3 (this p1 p2 p3)))
(cl-defmethod jm_mouseReleased_3 ((this LinesGraphicItem) l_mouseEvent l_xPixelsPerCell l_yPixelsPerCell)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_mouseDragged_3) (cl-defgeneric jm_mouseDragged_3 (this p1 p2 p3)))
(cl-defmethod jm_mouseDragged_3 ((this LinesGraphicItem) l_mouseEvent l_xPixelsPerCell l_yPixelsPerCell)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_mouseMoved_3) (cl-defgeneric jm_mouseMoved_3 (this p1 p2 p3)))
(cl-defmethod jm_mouseMoved_3 ((this LinesGraphicItem) l_mouseEvent l_x l_y)
  (let (l_mousePoint l_point)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_mousePoint (jm_createXY_2 (PointFactory.jm_getInstance_0) (slot-value (jm_getPoint_0 l_mouseEvent) 'f_x) (slot-value (jm_getPoint_0 l_mouseEvent) 'f_y)))
            (setf l_point (jm_createXY_2 (PointFactory.jm_getInstance_0) (JR.idiv (jm_getX_0 l_mousePoint) l_x) (JR.idiv (jm_getY_0 l_mousePoint) l_y)))
            (setf (JR.lexicalField this 'f_currentMousePoint) l_point)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "mouseMoved" l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_keyPressed_1) (cl-defgeneric jm_keyPressed_1 (this p1)))
(cl-defmethod jm_keyPressed_1 ((this LinesGraphicItem) l_keyEvent)
  (let (l_keyCode)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_keyCode (jm_getKeyCode_0 l_keyEvent))
            (if (= l_keyCode (slot-value l_keyEvent 'f_VK_ESCAPE))
                (progn
                (jm_setStatus_1 (StatusFactory.jm_getInstance_0) "Deactivated")
                (jm_deactivate_0 this))
                (if (= l_keyCode (slot-value l_keyEvent 'f_VK_UP))
                (progn
                (jm_translate_2 this 0 (JR.i32 (- 1))))
                (if (= l_keyCode (slot-value l_keyEvent 'f_VK_DOWN))
                (progn
                (jm_translate_2 this 0 1))
                (if (= l_keyCode (slot-value l_keyEvent 'f_VK_LEFT))
                (progn
                (jm_translate_2 this (JR.i32 (- 1)) 0))
                (if (= l_keyCode (slot-value l_keyEvent 'f_VK_RIGHT))
                (progn
                (jm_translate_2 this 1 0)))))))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (JR.lexicalField this 'f_gameInputStrings) 'f_KEY_PRESSED) l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_keyReleased_1) (cl-defgeneric jm_keyReleased_1 (this p1)))
(cl-defmethod jm_keyReleased_1 ((this LinesGraphicItem) l_keyEvent)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_keyTyped_1) (cl-defgeneric jm_keyTyped_1 (this p1)))
(cl-defmethod jm_keyTyped_1 ((this LinesGraphicItem) l_keyEvent)
  (let ()
    (cl-block jreturn nil)))
(JR.inheritStatics "LinesGraphicItem" "GraphicItemInterface")


(JR.classPackage "LinesGraphicItem" "org.allbinary.graphics.j2me.workarea.tools")

