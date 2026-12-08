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
;;;; package org.allbinary.animation.caption

(defclass CaptionAnimation (Animation)
  ((f_animationInterface :initform nil)
   (f_overlayAnimationInterface :initform nil)
   (f_captionDx :initform 0)
   (f_captionDy :initform 0)
   (f_dx :initform 0)
   (f_dy :initform 0)))

    
(defun CaptionAnimation.jnew_6 (l_animationInterface l_overlayAnimationInterface l_captionDx l_captionDy l_dx l_dy)
  (let ((this (make-instance 'CaptionAnimation)))
    (CaptionAnimation.jinit_6 this l_animationInterface l_overlayAnimationInterface l_captionDx l_captionDy l_dx l_dy)
    this))

(defun CaptionAnimation.jinit_6 (this l_animationInterface l_overlayAnimationInterface l_captionDx l_captionDy l_dx l_dy)
  (JR.superInit "Animation" 0 this)
    
    
    
    
    
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_animationInterface) l_animationInterface)
        (setf (JR.lexicalField this 'f_overlayAnimationInterface) l_overlayAnimationInterface)
        (setf (JR.lexicalField this 'f_captionDx) l_captionDx)
        (setf (JR.lexicalField this 'f_captionDy) l_captionDy)
        (setf (JR.lexicalField this 'f_dx) l_dx)
        (setf (JR.lexicalField this 'f_dy) l_dy)))
  this)

    
(unless (fboundp 'jm_nextFrame_0) (cl-defgeneric jm_nextFrame_0 (this)))
(cl-defmethod jm_nextFrame_0 ((this CaptionAnimation))
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_paintXY_3) (cl-defgeneric jm_paintXY_3 (this p1 p2 p3)))
(cl-defmethod jm_paintXY_3 ((this CaptionAnimation) l_graphics l_x l_y)
  (if (or (and l_graphics (with-no-warnings (cl-next-method-p)) (cl-find-class 'Graphics) (not (JR.instanceOf l_graphics 'Graphics)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (jm_paintXY_3 (JR.lexicalField this 'f_animationInterface) l_graphics (JR.i32 (+ l_x (JR.lexicalField this 'f_captionDx))) (JR.i32 (+ l_y (JR.lexicalField this 'f_captionDy))))
        (jm_paintXY_3 (JR.lexicalField this 'f_overlayAnimationInterface) l_graphics (JR.i32 (+ (JR.i32 (+ l_x (JR.lexicalField this 'f_captionDx))) (JR.lexicalField this 'f_dx))) (JR.i32 (+ (JR.i32 (+ l_y (JR.lexicalField this 'f_captionDy))) (JR.lexicalField this 'f_dy))))))))

    
(unless (fboundp 'jm_paintThreedXYZ_4) (cl-defgeneric jm_paintThreedXYZ_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_paintThreedXYZ_4 ((this CaptionAnimation) l_graphics l_x l_y l_z)
  (if (or (and l_graphics (with-no-warnings (cl-next-method-p)) (cl-find-class 'Graphics) (not (JR.instanceOf l_graphics 'Graphics)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (jm_paintThreedXYZ_4 (JR.lexicalField this 'f_animationInterface) l_graphics (JR.i32 (+ l_x (JR.lexicalField this 'f_captionDx))) (JR.i32 (+ l_y (JR.lexicalField this 'f_captionDy))) l_z)
        (jm_paintThreedXYZ_4 (JR.lexicalField this 'f_overlayAnimationInterface) l_graphics (JR.i32 (+ (JR.i32 (+ l_x (JR.lexicalField this 'f_captionDx))) (JR.lexicalField this 'f_dx))) (JR.i32 (+ (JR.i32 (+ l_y (JR.lexicalField this 'f_captionDy))) (JR.lexicalField this 'f_dy))) l_z)))))
(JR.inheritStatics "CaptionAnimation" "Animation")


(JR.classPackage "CaptionAnimation" "org.allbinary.animation.caption")

