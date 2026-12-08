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
;;;; package org.allbinary.graphics.paint

(defclass AnimationCompositePaintable (InitUpdatePaintable)
  ((f_animationInterface :initform nil)))

    
(defun AnimationCompositePaintable.jnew_1 (l_animationInterface)
  (let ((this (make-instance 'AnimationCompositePaintable)))
    (AnimationCompositePaintable.jinit_1 this l_animationInterface)
    this))

(defun AnimationCompositePaintable.jinit_1 (this l_animationInterface)
  (JR.superInit "InitUpdatePaintable" 0 this)
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_animationInterface) l_animationInterface)))
  this)

    
(unless (fboundp 'jm_paint_1) (cl-defgeneric jm_paint_1 (this p1)))
(cl-defmethod jm_paint_1 ((this AnimationCompositePaintable) l_graphics)
  (let ()
    (cl-block jreturn
        (jm_paintXY_3 (JR.lexicalField this 'f_animationInterface) l_graphics 0 0))))

    
(unless (fboundp 'jm_paintThreed_1) (cl-defgeneric jm_paintThreed_1 (this p1)))
(cl-defmethod jm_paintThreed_1 ((this AnimationCompositePaintable) l_graphics)
  (let ()
    (cl-block jreturn
        (jm_paintThreedXYZ_4 (JR.lexicalField this 'f_animationInterface) l_graphics 0 0 0))))
(JR.inheritStatics "AnimationCompositePaintable" "InitUpdatePaintable")


(JR.classPackage "AnimationCompositePaintable" "org.allbinary.graphics.paint")

