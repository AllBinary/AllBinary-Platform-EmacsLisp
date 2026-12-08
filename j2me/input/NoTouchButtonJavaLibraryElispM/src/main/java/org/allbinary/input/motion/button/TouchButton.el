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
;;;; package org.allbinary.input.motion.button

(defclass TouchButton (Paintable)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)
   (f_touchButtonInput :initform nil)
   (f_animationInterface :initform nil)
   (f_rawRectangle :initform nil)
   (f_xBorder :initform 0)
   (f_yBorder :initform 0)
   (f_rectangle :initform nil)
   (f_cellPosition :initform nil)
   (f_animationX :initform 0)
   (f_animationY :initform 0)))

    
(defun TouchButton.jnew_6 (l_touchButtonInput l_animationInterface l_rawRectangle l_cellPosition l_xBorder l_yBorder)
  (let ((this (make-instance 'TouchButton)))
    (TouchButton.jinit_6 this l_touchButtonInput l_animationInterface l_rawRectangle l_cellPosition l_xBorder l_yBorder)
    this))

(defun TouchButton.jinit_6 (this l_touchButtonInput l_animationInterface l_rawRectangle l_cellPosition l_xBorder l_yBorder)
  (JR.superInit "Paintable" 0 this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    
    
    
    
    
    (setf (slot-value this 'f_rectangle) (RectangleFactory.jstatic_SINGLETON))
    
    
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_touchButtonInput) l_touchButtonInput)
        (setf (JR.lexicalField this 'f_animationInterface) l_animationInterface)
        (setf (JR.lexicalField this 'f_rawRectangle) l_rawRectangle)
        (setf (JR.lexicalField this 'f_cellPosition) l_cellPosition)
        (setf (JR.lexicalField this 'f_xBorder) l_xBorder)
        (setf (JR.lexicalField this 'f_yBorder) l_yBorder)
        (jm_updateRectangle_0 this)
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) "Created: ") (jm_toString_0 this))) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR))))
  this)

    
(unless (fboundp 'jm_paint_1) (cl-defgeneric jm_paint_1 (this p1)))
(cl-defmethod jm_paint_1 ((this TouchButton) l_graphics)
  (if (or (and l_graphics (with-no-warnings (cl-next-method-p)) (cl-find-class 'Graphics) (not (JR.instanceOf l_graphics 'Graphics)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (jm_paintXY_3 (JR.lexicalField this 'f_animationInterface) l_graphics (JR.lexicalField this 'f_animationX) (JR.lexicalField this 'f_animationY))))))

    
(unless (fboundp 'jm_updateRectangle_0) (cl-defgeneric jm_updateRectangle_0 (this)))
(cl-defmethod jm_updateRectangle_0 ((this TouchButton))
  (let (l_x l_y l_pointFactory l_point)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_x (JR.i32 (* (jm_getWidth_0 (JR.lexicalField this 'f_rawRectangle)) (jm_getColumn_0 (JR.lexicalField this 'f_cellPosition)))))
            (setf l_y (JR.i32 (* (jm_getHeight_0 (JR.lexicalField this 'f_rawRectangle)) (jm_getRow_0 (JR.lexicalField this 'f_cellPosition)))))
            (setf l_pointFactory (PointFactory.jm_getInstance_0))
            (setf (JR.lexicalField this 'f_rectangle) (Rectangle.jnew_3 (jm_createXY_2 l_pointFactory (JR.i32 (+ l_x (JR.lexicalField this 'f_xBorder))) (JR.i32 (+ l_y (JR.lexicalField this 'f_yBorder)))) (jm_getWidth_0 (JR.lexicalField this 'f_rawRectangle)) (jm_getHeight_0 (JR.lexicalField this 'f_rawRectangle))))
            (setf l_point (jm_getPoint_0 (JR.lexicalField this 'f_rectangle)))
            (setf (JR.lexicalField this 'f_animationX) (jm_getX_0 l_point))
            (setf (JR.lexicalField this 'f_animationY) (jm_getY_0 l_point))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "updateRectangle" l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_getCellPositionP_0) (cl-defgeneric jm_getCellPositionP_0 (this)))
(cl-defmethod jm_getCellPositionP_0 ((this TouchButton))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_cellPosition)))))

    
(unless (fboundp 'jm_getRectangleP_0) (cl-defgeneric jm_getRectangleP_0 (this)))
(cl-defmethod jm_getRectangleP_0 ((this TouchButton))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_rectangle)))))

    
(unless (fboundp 'jm_getTouchButtonInput_0) (cl-defgeneric jm_getTouchButtonInput_0 (this)))
(cl-defmethod jm_getTouchButtonInput_0 ((this TouchButton))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_touchButtonInput)))))

    
(unless (fboundp 'jm_toString_0) (cl-defgeneric jm_toString_0 (this)))
(cl-defmethod jm_toString_0 ((this TouchButton))
  (let (l_stringBuffer l_stringUtil)
    (cl-block jreturn
        (setf l_stringBuffer (StringMaker.jnew_0))
        (setf l_stringUtil (StringUtil.jm_getInstance_0))
        (jm_append_1 l_stringBuffer "TouchButton: ")
        (jm_append_1 l_stringBuffer (jm_toString_1 l_stringUtil (JR.lexicalField this 'f_rectangle)))
        (jm_append_1 l_stringBuffer " CellPosition: ")
        (jm_append_1 l_stringBuffer (jm_toString_1 l_stringUtil (JR.lexicalField this 'f_cellPosition)))
        (jm_append_1 l_stringBuffer " xBorder: ")
        (jm_appendint_1 l_stringBuffer (JR.lexicalField this 'f_xBorder))
        (jm_append_1 l_stringBuffer " yBorder: ")
        (jm_appendint_1 l_stringBuffer (JR.lexicalField this 'f_yBorder))
        (cl-return-from jreturn (jm_toString_0 l_stringBuffer)))))
(JR.inheritStatics "TouchButton" "Paintable")


(JR.classPackage "TouchButton" "org.allbinary.input.motion.button")

