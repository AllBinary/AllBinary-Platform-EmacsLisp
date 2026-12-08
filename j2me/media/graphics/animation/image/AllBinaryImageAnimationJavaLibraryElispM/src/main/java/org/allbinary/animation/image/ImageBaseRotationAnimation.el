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
;;;; package org.allbinary.animation.image

(defclass ImageBaseRotationAnimation (RotationAnimation)
  ((f_image :initform nil)
   (f_anchor :initform 0)))

    
(defun ImageBaseRotationAnimation.jnew_4 (l_image l_angleInfo l_totalAngle l_animationBehavior)
  (let ((this (make-instance 'ImageBaseRotationAnimation)))
    (ImageBaseRotationAnimation.jinit_4 this l_image l_angleInfo l_totalAngle l_animationBehavior)
    this))

(defun ImageBaseRotationAnimation.jinit_4 (this l_image l_angleInfo l_totalAngle l_animationBehavior)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "RotationAnimation" 3 this l_angleInfo (CircularIndexUtil.jm_createInstance_1 (JR.idiv l_totalAngle (jm_getAngleIncrement_0 (jm_getAngleIncrementInfo_0 l_angleInfo)))) l_animationBehavior)
    
    (setf (slot-value this 'f_anchor) (Anchor.jstatic_TOP_LEFT)) nil)
        (setf (JR.lexicalField this 'f_image) l_image)))
  this)

    
(unless (fboundp 'jm_getAnimationSize_0) (cl-defgeneric jm_getAnimationSize_0 (this)))
(cl-defmethod jm_getAnimationSize_0 ((this ImageBaseRotationAnimation))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getSize_0 this)))))

    
(unless (fboundp 'jm_setSequence_1) (cl-defgeneric jm_setSequence_1 (this p1)))
(cl-defmethod jm_setSequence_1 ((this ImageBaseRotationAnimation) l_sequence)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_getSequence_0) (cl-defgeneric jm_getSequence_0 (this)))
(cl-defmethod jm_getSequence_0 ((this ImageBaseRotationAnimation))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (PrimitiveIntUtil.jm_getArrayInstance_0)))))

    
(unless (fboundp 'jm_paintXY_3) (cl-defgeneric jm_paintXY_3 (this p1 p2 p3)))
(cl-defmethod jm_paintXY_3 ((this ImageBaseRotationAnimation) l_graphics l_x l_y)
  (let ()
    (cl-block jreturn
        (jm_drawImage_4 l_graphics (JR.lexicalField this 'f_image) l_x l_y (JR.lexicalField this 'f_anchor)))))

    
(unless (fboundp 'jm_getImage_0) (cl-defgeneric jm_getImage_0 (this)))
(cl-defmethod jm_getImage_0 ((this ImageBaseRotationAnimation))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_image)))))

    
(unless (fboundp 'jm_getWidth_0) (cl-defgeneric jm_getWidth_0 (this)))
(cl-defmethod jm_getWidth_0 ((this ImageBaseRotationAnimation))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getWidth_0 (JR.lexicalField this 'f_image))))))

    
(unless (fboundp 'jm_getHeight_0) (cl-defgeneric jm_getHeight_0 (this)))
(cl-defmethod jm_getHeight_0 ((this ImageBaseRotationAnimation))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getHeight_0 (JR.lexicalField this 'f_image))))))

    
(unless (fboundp 'jm_close_0) (cl-defgeneric jm_close_0 (this)))
(cl-defmethod jm_close_0 ((this ImageBaseRotationAnimation))
  (let ()
    (cl-block jreturn
        (jm_disposeImage_1 (DisposalUtil.jm_getInstance_0) (JR.lexicalField this 'f_image)))))

    
(unless (fboundp 'jm_finalize_0) (cl-defgeneric jm_finalize_0 (this)))
(cl-defmethod jm_finalize_0 ((this ImageBaseRotationAnimation))
  (let ()
    (cl-block jreturn
        (jm_disposeImage_1 (DisposalUtil.jm_getInstance_0) (JR.lexicalField this 'f_image)))))
(JR.inheritStatics "ImageBaseRotationAnimation" "RotationAnimation")


(JR.classPackage "ImageBaseRotationAnimation" "org.allbinary.animation.image")

