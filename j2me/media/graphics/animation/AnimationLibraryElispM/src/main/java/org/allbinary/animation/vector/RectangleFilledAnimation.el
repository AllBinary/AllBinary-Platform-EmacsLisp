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

(defclass RectangleFilledAnimation (Animation)
  ((f_widthP :initform 0)
   (f_heightP :initform 0)))

(JR.registerInterfaces (quote RectangleFilledAnimation) (quote (ColorCompositeInterface )))

    
(defun RectangleFilledAnimation.jnew_3 (l_width l_height l_basicColor)
  (let ((this (make-instance 'RectangleFilledAnimation)))
    (RectangleFilledAnimation.jinit_3 this l_width l_height l_basicColor)
    this))

(defun RectangleFilledAnimation.jinit_3 (this l_width l_height l_basicColor)
  (JR.superInit "Animation" 0 this)
    
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_widthP) l_width)
        (setf (JR.lexicalField this 'f_heightP) l_height)
        (jm_setBasicColorP_1 this l_basicColor)))
  this)

    
(unless (fboundp 'jm_nextFrame_0) (cl-defgeneric jm_nextFrame_0 (this)))
(cl-defmethod jm_nextFrame_0 ((this RectangleFilledAnimation))
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_paintXY_3) (cl-defgeneric jm_paintXY_3 (this p1 p2 p3)))
(cl-defmethod jm_paintXY_3 ((this RectangleFilledAnimation) l_graphics l_x l_y)
  (if (or (and l_graphics (with-no-warnings (cl-next-method-p)) (cl-find-class 'Graphics) (not (JR.instanceOf l_graphics 'Graphics)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (jm_setBasicColorP3_3 (JR.lexicalField this 'f_basicSetColorUtil) l_graphics (jm_getBasicColorP_0 this) (jm_getColor_0 this))
        (jm_fillRect_4 l_graphics l_x l_y (JR.lexicalField this 'f_widthP) (JR.lexicalField this 'f_heightP))))))

    
(unless (fboundp 'jm_setWidth_1) (cl-defgeneric jm_setWidth_1 (this p1)))
(cl-defmethod jm_setWidth_1 ((this RectangleFilledAnimation) l_width)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_widthP) l_width))))

    
(unless (fboundp 'jm_setHeight_1) (cl-defgeneric jm_setHeight_1 (this p1)))
(cl-defmethod jm_setHeight_1 ((this RectangleFilledAnimation) l_height)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_heightP) l_height))))

    
(unless (fboundp 'jm_getBasicColorP_0) (cl-defgeneric jm_getBasicColorP_0 (this)))
(cl-defmethod jm_getBasicColorP_0 ((this RectangleFilledAnimation))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.superCall (quote Animation) (function jm_getBasicColorP_0) this)))))

    
(unless (fboundp 'jm_setBasicColorP_1) (cl-defgeneric jm_setBasicColorP_1 (this p1)))
(cl-defmethod jm_setBasicColorP_1 ((this RectangleFilledAnimation) l_basicColor)
  (if (or (and l_basicColor (with-no-warnings (cl-next-method-p)) (cl-find-class 'BasicColor) (not (JR.instanceOf l_basicColor 'BasicColor)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (JR.superCall (quote Animation) (function jm_setBasicColorP_1) this l_basicColor)))))
(JR.inheritStatics "RectangleFilledAnimation" "Animation")
(JR.inheritStatics "RectangleFilledAnimation" "ColorCompositeInterface")


(JR.classPackage "RectangleFilledAnimation" "org.allbinary.animation.vector")

