;;; -*- lexical-binding: t; -*-
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.animation.vector

(defclass ARectangleFilledAnimation (RectangleFilledAnimation)
  ((f_x :initform 0)
   (f_y :initform 0)))

    
(defun ARectangleFilledAnimation.jnew_0 ()
  (let ((this (make-instance 'ARectangleFilledAnimation)))
    (ARectangleFilledAnimation.jinit_0 this)
    this))

(defun ARectangleFilledAnimation.jinit_0 (this)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "RectangleFilledAnimation" 3 this 0 0 (slot-value (BasicColorFactory.jm_getInstance_0) 'f_BLACK))
    
     nil)))
  this)

    
(unless (fboundp 'jm_nextFrame_0) (cl-defgeneric jm_nextFrame_0 (this)))
(cl-defmethod jm_nextFrame_0 ((this ARectangleFilledAnimation))
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_paintXY_3) (cl-defgeneric jm_paintXY_3 (this p1 p2 p3)))
(cl-defmethod jm_paintXY_3 ((this ARectangleFilledAnimation) l_graphics l_unusedX l_unusedY)
  (if (or (and l_graphics (with-no-warnings (cl-next-method-p)) (cl-find-class 'Graphics) (not (JR.instanceOf l_graphics 'Graphics)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (JR.superCall (quote RectangleFilledAnimation) (function jm_paintXY_3) this l_graphics (JR.lexicalField this 'f_x) (JR.lexicalField this 'f_y))))))
(JR.inheritStatics "ARectangleFilledAnimation" "RectangleFilledAnimation")


(JR.classPackage "ARectangleFilledAnimation" "org.allbinary.animation.vector")

