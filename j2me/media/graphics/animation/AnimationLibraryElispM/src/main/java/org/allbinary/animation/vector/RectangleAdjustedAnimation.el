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
;;;; package org.allbinary.animation.vector

(defclass RectangleAdjustedAnimation (Animation)
  ((f_width :initform 0)
   (f_height :initform 0)
   (f_offsetX :initform 0)
   (f_offsetY :initform 0)))

(JR.registerInterfaces (quote RectangleAdjustedAnimation) (quote (ColorCompositeInterface )))

    
(defun RectangleAdjustedAnimation.jnew_5 (l_width l_height l_offsetX l_offsetY l_basicColor)
  (let ((this (make-instance 'RectangleAdjustedAnimation)))
    (RectangleAdjustedAnimation.jinit_5 this l_width l_height l_offsetX l_offsetY l_basicColor)
    this))

(defun RectangleAdjustedAnimation.jinit_5 (this l_width l_height l_offsetX l_offsetY l_basicColor)
  (JR.superInit "Animation" 0 this)
    
    
    
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_width) l_width)
        (setf (JR.lexicalField this 'f_height) l_height)
        (setf (JR.lexicalField this 'f_offsetX) l_offsetX)
        (setf (JR.lexicalField this 'f_offsetY) l_offsetY)
        (jm_setBasicColorP_1 this l_basicColor)))
  this)

    
(unless (fboundp 'jm_nextFrame_0) (cl-defgeneric jm_nextFrame_0 (this)))
(cl-defmethod jm_nextFrame_0 ((this RectangleAdjustedAnimation))
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_paintXY_3) (cl-defgeneric jm_paintXY_3 (this p1 p2 p3)))
(cl-defmethod jm_paintXY_3 ((this RectangleAdjustedAnimation) l_graphics l_x l_y)
  (if (or (and l_graphics (with-no-warnings (cl-next-method-p)) (cl-find-class 'Graphics) (not (JR.instanceOf l_graphics 'Graphics)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (jm_setBasicColorP3_3 (JR.lexicalField this 'f_basicSetColorUtil) l_graphics (jm_getBasicColorP_0 this) (jm_getColor_0 this))
        (jm_drawRect_4 l_graphics (JR.i32 (+ l_x (JR.lexicalField this 'f_offsetX))) (JR.i32 (+ l_y (JR.lexicalField this 'f_offsetY))) (JR.lexicalField this 'f_width) (JR.lexicalField this 'f_height))))))

    
(unless (fboundp 'jm_setWidth_1) (cl-defgeneric jm_setWidth_1 (this p1)))
(cl-defmethod jm_setWidth_1 ((this RectangleAdjustedAnimation) l_width)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_width) l_width))))

    
(unless (fboundp 'jm_setHeight_1) (cl-defgeneric jm_setHeight_1 (this p1)))
(cl-defmethod jm_setHeight_1 ((this RectangleAdjustedAnimation) l_height)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_height) l_height))))

    
(unless (fboundp 'jm_setOffsetX_1) (cl-defgeneric jm_setOffsetX_1 (this p1)))
(cl-defmethod jm_setOffsetX_1 ((this RectangleAdjustedAnimation) l_offsetX)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_offsetX) l_offsetX))))

    
(unless (fboundp 'jm_setOffsetY_1) (cl-defgeneric jm_setOffsetY_1 (this p1)))
(cl-defmethod jm_setOffsetY_1 ((this RectangleAdjustedAnimation) l_offsetY)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_offsetY) l_offsetY))))

    
(unless (fboundp 'jm_getBasicColorP_0) (cl-defgeneric jm_getBasicColorP_0 (this)))
(cl-defmethod jm_getBasicColorP_0 ((this RectangleAdjustedAnimation))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.superCall (quote Animation) (function jm_getBasicColorP_0) this)))))

    
(unless (fboundp 'jm_setBasicColorP_1) (cl-defgeneric jm_setBasicColorP_1 (this p1)))
(cl-defmethod jm_setBasicColorP_1 ((this RectangleAdjustedAnimation) l_basicColor)
  (if (or (and l_basicColor (with-no-warnings (cl-next-method-p)) (cl-find-class 'BasicColor) (not (JR.instanceOf l_basicColor 'BasicColor)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (JR.superCall (quote Animation) (function jm_setBasicColorP_1) this l_basicColor)))))
(JR.inheritStatics "RectangleAdjustedAnimation" "Animation")
(JR.inheritStatics "RectangleAdjustedAnimation" "ColorCompositeInterface")


(JR.classPackage "RectangleAdjustedAnimation" "org.allbinary.animation.vector")

