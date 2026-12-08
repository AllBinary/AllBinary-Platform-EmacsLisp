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

(defclass ImageAnimation (IndexedAnimation)
  ((f_image :initform nil)
   (f_anchor :initform 0)))

    
(defun ImageAnimation.jnew_2 (l_image l_animationBehavior)
  (let ((this (make-instance 'ImageAnimation)))
    (ImageAnimation.jinit_2 this l_image l_animationBehavior)
    this))

(defun ImageAnimation.jinit_2 (this l_image l_animationBehavior)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "IndexedAnimation" 1 this l_animationBehavior)
    
    (setf (slot-value this 'f_anchor) (Anchor.jstatic_TOP_LEFT)) nil)
        (setf (JR.lexicalField this 'f_image) l_image)))
  this)

    
(unless (fboundp 'jm_getAnimationSize_0) (cl-defgeneric jm_getAnimationSize_0 (this)))
(cl-defmethod jm_getAnimationSize_0 ((this ImageAnimation))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getSize_0 this)))))

    
(unless (fboundp 'jm_nextFrame_0) (cl-defgeneric jm_nextFrame_0 (this)))
(cl-defmethod jm_nextFrame_0 ((this ImageAnimation))
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_previousFrame_0) (cl-defgeneric jm_previousFrame_0 (this)))
(cl-defmethod jm_previousFrame_0 ((this ImageAnimation))
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_setFrame_1) (cl-defgeneric jm_setFrame_1 (this p1)))
(cl-defmethod jm_setFrame_1 ((this ImageAnimation) l_index)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_getFrame_0) (cl-defgeneric jm_getFrame_0 (this)))
(cl-defmethod jm_getFrame_0 ((this ImageAnimation))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn 0))))

    
(unless (fboundp 'jm_getSize_0) (cl-defgeneric jm_getSize_0 (this)))
(cl-defmethod jm_getSize_0 ((this ImageAnimation))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn 1))))

    
(unless (fboundp 'jm_setSequence_1) (cl-defgeneric jm_setSequence_1 (this p1)))
(cl-defmethod jm_setSequence_1 ((this ImageAnimation) l_sequence)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_getSequence_0) (cl-defgeneric jm_getSequence_0 (this)))
(cl-defmethod jm_getSequence_0 ((this ImageAnimation))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (PrimitiveIntUtil.jm_getArrayInstance_0)))))

    
(unless (fboundp 'jm_paintXY_3) (cl-defgeneric jm_paintXY_3 (this p1 p2 p3)))
(cl-defmethod jm_paintXY_3 ((this ImageAnimation) l_graphics l_x l_y)
  (let ()
    (cl-block jreturn
        (jm_drawImage_4 l_graphics (JR.lexicalField this 'f_image) l_x l_y (JR.lexicalField this 'f_anchor)))))

    
(unless (fboundp 'jm_getImage_0) (cl-defgeneric jm_getImage_0 (this)))
(cl-defmethod jm_getImage_0 ((this ImageAnimation))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_image)))))

    
(unless (fboundp 'jm_close_0) (cl-defgeneric jm_close_0 (this)))
(cl-defmethod jm_close_0 ((this ImageAnimation))
  (let ()
    (cl-block jreturn
        (jm_disposeImage_1 (DisposalUtil.jm_getInstance_0) (JR.lexicalField this 'f_image)))))

    
(unless (fboundp 'jm_finalize_0) (cl-defgeneric jm_finalize_0 (this)))
(cl-defmethod jm_finalize_0 ((this ImageAnimation))
  (let ()
    (cl-block jreturn
        (jm_disposeImage_1 (DisposalUtil.jm_getInstance_0) (JR.lexicalField this 'f_image)))))
(JR.inheritStatics "ImageAnimation" "IndexedAnimation")


(JR.classPackage "ImageAnimation" "org.allbinary.animation.image")

