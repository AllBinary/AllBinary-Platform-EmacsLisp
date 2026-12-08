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
;;;; package org.allbinary.animation

(defclass IndexedAnimation (Animation)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)
   (f_animationBehaviorP :initform nil)))

(JR.registerInterfaces (quote IndexedAnimation) (quote (IndexedAnimationInterface )))

    
(defun IndexedAnimation.jnew_1 (l_animationBehavior)
  (let ((this (make-instance 'IndexedAnimation)))
    (IndexedAnimation.jinit_1 this l_animationBehavior)
    this))

(defun IndexedAnimation.jinit_1 (this l_animationBehavior)
  (JR.superInit "Animation" 0 this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_animationBehaviorP) l_animationBehavior)))
  this)

    
(unless (fboundp 'jm_getAnimationBehavior_0) (cl-defgeneric jm_getAnimationBehavior_0 (this)))
(cl-defmethod jm_getAnimationBehavior_0 ((this IndexedAnimation))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_animationBehaviorP)))))

    
(unless (fboundp 'jm_reset_0) (cl-defgeneric jm_reset_0 (this)))
(cl-defmethod jm_reset_0 ((this IndexedAnimation))
  (let ()
    (cl-block jreturn
        (jm_reset_0 (JR.lexicalField this 'f_animationBehaviorP))
        (jm_setFrame_1 this 0))))

    
(unless (fboundp 'jm_setFrame_1) (cl-defgeneric jm_setFrame_1 (this p1)))
(cl-defmethod jm_setFrame_1 ((this IndexedAnimation) l_index)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_getFrame_0) (cl-defgeneric jm_getFrame_0 (this)))
(cl-defmethod jm_getFrame_0 ((this IndexedAnimation))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn 0))))

    
(unless (fboundp 'jm_getAnimationSize_0) (cl-defgeneric jm_getAnimationSize_0 (this)))
(cl-defmethod jm_getAnimationSize_0 ((this IndexedAnimation))
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "Exception" (slot-value (JR.lexicalField this 'f_commonStrings) 'f_NOT_IMPLEMENTED))))))

    
(unless (fboundp 'jm_getSize_0) (cl-defgeneric jm_getSize_0 (this)))
(cl-defmethod jm_getSize_0 ((this IndexedAnimation))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn 0))))

    
(unless (fboundp 'jm_previousFrame_0) (cl-defgeneric jm_previousFrame_0 (this)))
(cl-defmethod jm_previousFrame_0 ((this IndexedAnimation))
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_isLastFrame_0) (cl-defgeneric jm_isLastFrame_0 (this)))
(cl-defmethod jm_isLastFrame_0 ((this IndexedAnimation))
  (let ()
    (cl-block jreturn
        (if (= (jm_getFrame_0 this) (JR.i32 (- (jm_getSize_0 this) 1)))
            (progn
            (cl-return-from jreturn t))
            (progn
            (cl-return-from jreturn nil))))))

    
(unless (fboundp 'jm_setSequence_1) (cl-defgeneric jm_setSequence_1 (this p1)))
(cl-defmethod jm_setSequence_1 ((this IndexedAnimation) l_sequence)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_getSequence_0) (cl-defgeneric jm_getSequence_0 (this)))
(cl-defmethod jm_getSequence_0 ((this IndexedAnimation))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (PrimitiveIntUtil.jm_getArrayInstance_0)))))

    
(unless (fboundp 'jm_setState_1) (cl-defgeneric jm_setState_1 (this p1)))
(cl-defmethod jm_setState_1 ((this IndexedAnimation) l_indexedAnimation)
  (let ()
    (cl-block jreturn
        (jm_setFrame_1 this (jm_getFrame_0 l_indexedAnimation))
        (jm_setDx_1 this (jm_getDx_0 l_indexedAnimation))
        (jm_setDy_1 this (jm_getDy_0 l_indexedAnimation)))))

    
(unless (fboundp 'jm_getWidth_0) (cl-defgeneric jm_getWidth_0 (this)))
(cl-defmethod jm_getWidth_0 ((this IndexedAnimation))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn 0))))

    
(unless (fboundp 'jm_getHeight_0) (cl-defgeneric jm_getHeight_0 (this)))
(cl-defmethod jm_getHeight_0 ((this IndexedAnimation))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn 0))))
(JR.inheritStatics "IndexedAnimation" "Animation")
(JR.inheritStatics "IndexedAnimation" "IndexedAnimationInterface")


(JR.classPackage "IndexedAnimation" "org.allbinary.animation")

