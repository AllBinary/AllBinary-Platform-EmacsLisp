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

(defclass SelectionTool (JObject)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)
   (f_canvasJPanel :initform nil)
   (f_active :initform nil)
   (f_controlIdDown :initform nil)
   (f_rectColor :initform nil)
   (f_startPoint :initform nil)
   (f_endPoint :initform nil)))

(JR.registerInterfaces (quote SelectionTool) (quote (GraphicItemInterface )))

(defvar SelectionTool.jcell_NAME :jnone)
(defun SelectionTool.jstatic_NAME ()
  (when (eq SelectionTool.jcell_NAME :jnone) (setq SelectionTool.jcell_NAME nil) (setq SelectionTool.jcell_NAME "Selection Tool"))
  SelectionTool.jcell_NAME)
(defun SelectionTool.jset_NAME (value) (setq SelectionTool.jcell_NAME value))
(gv-define-simple-setter SelectionTool.jstatic_NAME SelectionTool.jset_NAME)

    
(defun SelectionTool.jnew_1 (l_canvasJPanel)
  (let ((this (make-instance 'SelectionTool)))
    (SelectionTool.jinit_1 this l_canvasJPanel)
    this))

(defun SelectionTool.jinit_1 (this l_canvasJPanel)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    
    (setf (slot-value this 'f_active) t)
    
    (setf (slot-value this 'f_rectColor) (Color.jnew_1 (jm_intValue_0 (slot-value (BasicColorFactory.jm_getInstance_0) 'f_RED))))
    (setf (slot-value this 'f_startPoint) (slot-value (PointFactory.jm_getInstance_0) 'f_ZERO_ZERO))
    (setf (slot-value this 'f_endPoint) (JR.lexicalField this 'f_startPoint))
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_canvasJPanel) l_canvasJPanel)))
  this)

    
(unless (fboundp 'jm_setColor_1) (cl-defgeneric jm_setColor_1 (this p1)))
(cl-defmethod jm_setColor_1 ((this SelectionTool) l_color)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_getTreeNode_0) (cl-defgeneric jm_getTreeNode_0 (this)))
(cl-defmethod jm_getTreeNode_0 ((this SelectionTool))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_getPointsInterface_0) (cl-defgeneric jm_getPointsInterface_0 (this)))
(cl-defmethod jm_getPointsInterface_0 ((this SelectionTool))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_setPointsInterface_1) (cl-defgeneric jm_setPointsInterface_1 (this p1)))
(cl-defmethod jm_setPointsInterface_1 ((this SelectionTool) l_points)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_isValid_0) (cl-defgeneric jm_isValid_0 (this)))
(cl-defmethod jm_isValid_0 ((this SelectionTool))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn t))))

    
(unless (fboundp 'jm_isActive_0) (cl-defgeneric jm_isActive_0 (this)))
(cl-defmethod jm_isActive_0 ((this SelectionTool))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_active)))))

    
(unless (fboundp 'jm_deactivate_0) (cl-defgeneric jm_deactivate_0 (this)))
(cl-defmethod jm_deactivate_0 ((this SelectionTool))
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_activate_0) (cl-defgeneric jm_activate_0 (this)))
(cl-defmethod jm_activate_0 ((this SelectionTool))
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_setFulcrumPoint_1) (cl-defgeneric jm_setFulcrumPoint_1 (this p1)))
(cl-defmethod jm_setFulcrumPoint_1 ((this SelectionTool) l_point)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_translate_2) (cl-defgeneric jm_translate_2 (this p1 p2)))
(cl-defmethod jm_translate_2 ((this SelectionTool) l_x l_y)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_setRotate_1) (cl-defgeneric jm_setRotate_1 (this p1)))
(cl-defmethod jm_setRotate_1 ((this SelectionTool) l_theta)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_addRotate_1) (cl-defgeneric jm_addRotate_1 (this p1)))
(cl-defmethod jm_addRotate_1 ((this SelectionTool) l_theta)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_setAngle_1) (cl-defgeneric jm_setAngle_1 (this p1)))
(cl-defmethod jm_setAngle_1 ((this SelectionTool) l_angle)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_addAngle_1) (cl-defgeneric jm_addAngle_1 (this p1)))
(cl-defmethod jm_addAngle_1 ((this SelectionTool) l_angle)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_getAngle_0) (cl-defgeneric jm_getAngle_0 (this)))
(cl-defmethod jm_getAngle_0 ((this SelectionTool))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn 0.0))))

    
(unless (fboundp 'jm_makeSelection_0) (cl-defgeneric jm_makeSelection_0 (this)))
(cl-defmethod jm_makeSelection_0 ((this SelectionTool))
  (let (l_xRect l_xRect2 l_yRect l_yRect2 l_hashMap l_graphicItemArray l_size l_item l_index)
    (cl-block jreturn
        (setf l_xRect (jm_getXRect_0 this))
        (setf l_xRect2 (JR.i32 (+ (abs (JR.i32 (- (jm_getX_0 (JR.lexicalField this 'f_endPoint)) (jm_getX_0 (JR.lexicalField this 'f_startPoint))))) l_xRect)))
        (setf l_yRect (jm_getYRect_0 this))
        (setf l_yRect2 (JR.i32 (+ (abs (JR.i32 (- (jm_getY_0 (JR.lexicalField this 'f_endPoint)) (jm_getY_0 (JR.lexicalField this 'f_startPoint))))) l_yRect)))
        (setf l_hashMap (jm_getGraphicItemHashMap_0 (JR.lexicalField this 'f_canvasJPanel)))
        (setf l_graphicItemArray (jm_toArray_0 (jm_keySet_0 l_hashMap)))
        (setf l_size (length l_graphicItemArray))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_item (jm_get_1 l_hashMap (aref l_graphicItemArray l_index)))
            (if (eq (jm_getName_0 l_item) (LinesGraphicItem.jm_getStaticName_0))
                (progn
                (if (RectangleCollisionPointUtil.jm_allPointsInsideCell_7 l_xRect l_yRect l_xRect2 l_yRect2 (jm_getPoints_0 (jm_getPointsInterface_0 l_item)) (jm_getXPixelsPerWorkAreaPixel_0 (JR.lexicalField this 'f_canvasJPanel)) (jm_getYPixelsPerWorkAreaPixel_0 (JR.lexicalField this 'f_canvasJPanel)))
                    (progn
                    (jm_setColor_1 l_item (Color.jstatic_YELLOW))
                    (jm_activate_0 l_item))
                    (if (not (JR.lexicalField this 'f_controlIdDown))
                    (progn
                    (jm_setColor_1 l_item (Color.jstatic_WHITE))
                    (jm_deactivate_0 l_item)))))))
                (setf l_index (JR.i32 (+ l_index 1)))))))))

    
(unless (fboundp 'jm_getXRect_0) (cl-defgeneric jm_getXRect_0 (this)))
(cl-defmethod jm_getXRect_0 ((this SelectionTool))
  (let (l_xDiff l_xRect)
    (cl-block jreturn
        (setf l_xDiff (JR.i32 (- (jm_getX_0 (JR.lexicalField this 'f_endPoint)) (jm_getX_0 (JR.lexicalField this 'f_startPoint)))))
        (setf l_xRect (jm_getX_0 (JR.lexicalField this 'f_startPoint)))
        (if (< l_xDiff 0)
            (progn
            (setf l_xRect (jm_getX_0 (JR.lexicalField this 'f_endPoint)))))
        (cl-return-from jreturn l_xRect))))

    
(unless (fboundp 'jm_getYRect_0) (cl-defgeneric jm_getYRect_0 (this)))
(cl-defmethod jm_getYRect_0 ((this SelectionTool))
  (let (l_yDiff l_yRect)
    (cl-block jreturn
        (setf l_yDiff (JR.i32 (- (jm_getY_0 (JR.lexicalField this 'f_endPoint)) (jm_getY_0 (JR.lexicalField this 'f_startPoint)))))
        (setf l_yRect (jm_getY_0 (JR.lexicalField this 'f_startPoint)))
        (if (< l_yDiff 0)
            (progn
            (setf l_yRect (jm_getY_0 (JR.lexicalField this 'f_endPoint)))))
        (cl-return-from jreturn l_yRect))))

    
(unless (fboundp 'jm_paint_5) (cl-defgeneric jm_paint_5 (this p1 p2 p3 p4 p5)))
(cl-defmethod jm_paint_5 ((this SelectionTool) l_g l_canvasAngle l_dimension l_x l_y)
  (let (l_xRect l_width l_yRect l_height)
    (cl-block jreturn
        (jm_setColor_1 l_g (JR.lexicalField this 'f_rectColor))
        (setf l_xRect (jm_getXRect_0 this))
        (setf l_width (abs (JR.i32 (- (jm_getX_0 (JR.lexicalField this 'f_endPoint)) (jm_getX_0 (JR.lexicalField this 'f_startPoint))))))
        (setf l_yRect (jm_getYRect_0 this))
        (setf l_height (abs (JR.i32 (- (jm_getY_0 (JR.lexicalField this 'f_endPoint)) (jm_getY_0 (JR.lexicalField this 'f_startPoint))))))
        (jm_drawRect_4 l_g l_xRect l_yRect l_width l_height))))

    
(unless (fboundp 'jm_toDom_1) (cl-defgeneric jm_toDom_1 (this p1)))
(cl-defmethod jm_toDom_1 ((this SelectionTool) l_canvasDom)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_removePoint_0) (cl-defgeneric jm_removePoint_0 (this)))
(cl-defmethod jm_removePoint_0 ((this SelectionTool))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_addPoint_1) (cl-defgeneric jm_addPoint_1 (this p1)))
(cl-defmethod jm_addPoint_1 ((this SelectionTool) l_point)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_getName_0) (cl-defgeneric jm_getName_0 (this)))
(cl-defmethod jm_getName_0 ((this SelectionTool))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (SelectionTool.jstatic_NAME)))))

    
(defun SelectionTool.jm_getStaticName_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (SelectionTool.jstatic_NAME)))))

    
(unless (fboundp 'jm_mouseClicked_3) (cl-defgeneric jm_mouseClicked_3 (this p1 p2 p3)))
(cl-defmethod jm_mouseClicked_3 ((this SelectionTool) l_mouseEvent l_xPixelsPerCell l_yPixelsPerCell)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_mouseMoved_3) (cl-defgeneric jm_mouseMoved_3 (this p1 p2 p3)))
(cl-defmethod jm_mouseMoved_3 ((this SelectionTool) l_mouseEvent l_xPixelsPerCell l_yPixelsPerCell)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_mouseEntered_1) (cl-defgeneric jm_mouseEntered_1 (this p1)))
(cl-defmethod jm_mouseEntered_1 ((this SelectionTool) l_mouseEvent)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_mouseExited_1) (cl-defgeneric jm_mouseExited_1 (this p1)))
(cl-defmethod jm_mouseExited_1 ((this SelectionTool) l_mouseEvent)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_mousePressed_3) (cl-defgeneric jm_mousePressed_3 (this p1 p2 p3)))
(cl-defmethod jm_mousePressed_3 ((this SelectionTool) l_mouseEvent l_xPixelsPerCell l_yPixelsPerCell)
  (let ()
    (cl-block jreturn
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this (slot-value (MouseStrings.jm_getInstance_0) 'f_MOUSE_PRESSED))
        (setf (JR.lexicalField this 'f_startPoint) (jm_createXY_2 (PointFactory.jm_getInstance_0) (jm_getX_0 l_mouseEvent) (jm_getY_0 l_mouseEvent)))
        (setf (JR.lexicalField this 'f_endPoint) (JR.lexicalField this 'f_startPoint)))))

    
(unless (fboundp 'jm_mouseReleased_3) (cl-defgeneric jm_mouseReleased_3 (this p1 p2 p3)))
(cl-defmethod jm_mouseReleased_3 ((this SelectionTool) l_mouseEvent l_xPixelsPerCell l_yPixelsPerCell)
  (let ()
    (cl-block jreturn
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this (slot-value (MouseStrings.jm_getInstance_0) 'f_MOUSE_RELEASED))
        (setf (JR.lexicalField this 'f_endPoint) (jm_createXY_2 (PointFactory.jm_getInstance_0) (jm_getX_0 l_mouseEvent) (jm_getY_0 l_mouseEvent)))
        (setf (JR.lexicalField this 'f_active) nil)
        (jm_makeSelection_0 this))))

    
(unless (fboundp 'jm_mouseDragged_3) (cl-defgeneric jm_mouseDragged_3 (this p1 p2 p3)))
(cl-defmethod jm_mouseDragged_3 ((this SelectionTool) l_mouseEvent l_xPixelsPerCell l_yPixelsPerCell)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_endPoint) (jm_createXY_2 (PointFactory.jm_getInstance_0) (jm_getX_0 l_mouseEvent) (jm_getY_0 l_mouseEvent))))))

    
(unless (fboundp 'jm_keyPressed_1) (cl-defgeneric jm_keyPressed_1 (this p1)))
(cl-defmethod jm_keyPressed_1 ((this SelectionTool) l_keyEvent)
  (let ()
    (cl-block jreturn
        (if (eq (jm_getKeyCode_0 l_keyEvent) (slot-value l_keyEvent 'f_VK_CONTROL))
            (progn
            (setf (JR.lexicalField this 'f_controlIdDown) t))))))

    
(unless (fboundp 'jm_keyReleased_1) (cl-defgeneric jm_keyReleased_1 (this p1)))
(cl-defmethod jm_keyReleased_1 ((this SelectionTool) l_keyEvent)
  (let ()
    (cl-block jreturn
        (if (eq (jm_getKeyCode_0 l_keyEvent) (slot-value l_keyEvent 'f_VK_CONTROL))
            (progn
            (setf (JR.lexicalField this 'f_controlIdDown) nil))))))

    
(unless (fboundp 'jm_keyTyped_1) (cl-defgeneric jm_keyTyped_1 (this p1)))
(cl-defmethod jm_keyTyped_1 ((this SelectionTool) l_keyEvent)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_duplicate_0) (cl-defgeneric jm_duplicate_0 (this)))
(cl-defmethod jm_duplicate_0 ((this SelectionTool))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))
(JR.inheritStatics "SelectionTool" "GraphicItemInterface")


(JR.classPackage "SelectionTool" "org.allbinary.graphics.j2me.workarea.tools")

