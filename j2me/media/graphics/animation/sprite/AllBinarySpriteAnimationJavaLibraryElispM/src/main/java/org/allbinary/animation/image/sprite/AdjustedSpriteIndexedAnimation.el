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
;;;; package org.allbinary.animation.image.sprite

(defclass AdjustedSpriteIndexedAnimation (SpriteIndexedAnimation)
  ((f_dx :initform 0)
   (f_dy :initform 0)))

    
(defun AdjustedSpriteIndexedAnimation.jnew_6 (l_sprite l_image l_basicColorArray l_dx l_dy l_animationBehavior)
  (let ((this (make-instance 'AdjustedSpriteIndexedAnimation)))
    (AdjustedSpriteIndexedAnimation.jinit_6 this l_sprite l_image l_basicColorArray l_dx l_dy l_animationBehavior)
    this))

(defun AdjustedSpriteIndexedAnimation.jinit_6 (this l_sprite l_image l_basicColorArray l_dx l_dy l_animationBehavior)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "SpriteIndexedAnimation" 4 this l_sprite l_image l_basicColorArray l_animationBehavior)
    
     nil)
        (setf (JR.lexicalField this 'f_dx) l_dx)
        (setf (JR.lexicalField this 'f_dy) l_dy)))
  this)

    
(unless (fboundp 'jm_paintFrame_4) (cl-defgeneric jm_paintFrame_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_paintFrame_4 ((this AdjustedSpriteIndexedAnimation) l_graphics l_frame l_x l_y)
  (if (or (and l_graphics (with-no-warnings (cl-next-method-p)) (cl-find-class 'Graphics) (not (JR.instanceOf l_graphics 'Graphics)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (jm_setFrame_1 this l_frame)
        (jm_setPosition_2 (JR.lexicalField this 'f_sprite) (JR.i32 (+ l_x (JR.lexicalField this 'f_dx))) (JR.i32 (+ l_y (JR.lexicalField this 'f_dy))))
        (JR.superCall (quote SpriteIndexedAnimation) (function jm_paint_1) this l_graphics)))))

    
(unless (fboundp 'jm_paintXY_3) (cl-defgeneric jm_paintXY_3 (this p1 p2 p3)))
(cl-defmethod jm_paintXY_3 ((this AdjustedSpriteIndexedAnimation) l_g l_x l_y)
  (if (or (and l_g (with-no-warnings (cl-next-method-p)) (cl-find-class 'Graphics) (not (JR.instanceOf l_g 'Graphics)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (jm_setPosition_2 (JR.lexicalField this 'f_sprite) (JR.i32 (+ l_x (JR.lexicalField this 'f_dx))) (JR.i32 (+ l_y (JR.lexicalField this 'f_dy))))
        (JR.superCall (quote SpriteIndexedAnimation) (function jm_paint_1) this l_g)))))

    
(unless (fboundp 'jm_paint_1) (cl-defgeneric jm_paint_1 (this p1)))
(cl-defmethod jm_paint_1 ((this AdjustedSpriteIndexedAnimation) l_g)
  (if (or (and l_g (with-no-warnings (cl-next-method-p)) (cl-find-class 'Graphics) (not (JR.instanceOf l_g 'Graphics)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (jm_setPosition_2 (JR.lexicalField this 'f_sprite) (JR.lexicalField this 'f_dx) (JR.lexicalField this 'f_dy))
        (JR.superCall (quote SpriteIndexedAnimation) (function jm_paint_1) this l_g)))))
(JR.inheritStatics "AdjustedSpriteIndexedAnimation" "SpriteIndexedAnimation")


(JR.classPackage "AdjustedSpriteIndexedAnimation" "org.allbinary.animation.image.sprite")

