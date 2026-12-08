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
;;;; package org.allbinary.animation.compound

(defclass SimultaneousCompoundIndexAnimationInterfaceFactory (JObject)
  ((f_basicAnimationInterfaceFactoryInterfaceArray :initform nil)
   (f_animationBehaviorFactory :initform nil)))

(JR.registerInterfaces (quote SimultaneousCompoundIndexAnimationInterfaceFactory) (quote (AnimationInterfaceFactoryInterface )))

    
(defun SimultaneousCompoundIndexAnimationInterfaceFactory.jnew_2 (l_basicAnimationInterfaceFactoryInterfaceArray l_animationBehaviorFactory)
  (let ((this (make-instance 'SimultaneousCompoundIndexAnimationInterfaceFactory)))
    (SimultaneousCompoundIndexAnimationInterfaceFactory.jinit_2 this l_basicAnimationInterfaceFactoryInterfaceArray l_animationBehaviorFactory)
    this))

(defun SimultaneousCompoundIndexAnimationInterfaceFactory.jinit_2 (this l_basicAnimationInterfaceFactoryInterfaceArray l_animationBehaviorFactory)
    
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_basicAnimationInterfaceFactoryInterfaceArray) l_basicAnimationInterfaceFactoryInterfaceArray)
        (setf (JR.lexicalField this 'f_animationBehaviorFactory) l_animationBehaviorFactory)))
  this)

    
(unless (fboundp 'jm_getInstance_1) (cl-defgeneric jm_getInstance_1 (this p1)))
(cl-defmethod jm_getInstance_1 ((this SimultaneousCompoundIndexAnimationInterfaceFactory) l_instanceId)
  (let (l_size l_animationInterfaceArray l_index)
    (cl-block jreturn
        (setf l_size (length (JR.lexicalField this 'f_basicAnimationInterfaceFactoryInterfaceArray)))
        (setf l_animationInterfaceArray (JR.newArray nil l_size))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf (aref l_animationInterfaceArray l_index) (jm_getInstance_1 (aref (JR.lexicalField this 'f_basicAnimationInterfaceFactoryInterfaceArray) l_index) l_instanceId)))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (cl-return-from jreturn (jm_getOrCreate_1 this l_animationInterfaceArray)))))

    
(unless (fboundp 'jm_getOrCreate_1) (cl-defgeneric jm_getOrCreate_1 (this p1)))
(cl-defmethod jm_getOrCreate_1 ((this SimultaneousCompoundIndexAnimationInterfaceFactory) l_animationInterfaceArray)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (SimultaneousCompoundIndexAnimation.jnew_2 l_animationInterfaceArray (jm_getOrCreateInstance_0 (JR.lexicalField this 'f_animationBehaviorFactory)))))))

    
(unless (fboundp 'jm_getBasicAnimationInterfaceFactoryInterfaceArray_0) (cl-defgeneric jm_getBasicAnimationInterfaceFactoryInterfaceArray_0 (this)))
(cl-defmethod jm_getBasicAnimationInterfaceFactoryInterfaceArray_0 ((this SimultaneousCompoundIndexAnimationInterfaceFactory))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_basicAnimationInterfaceFactoryInterfaceArray)))))

    
(unless (fboundp 'jm_setInitialScale_1) (cl-defgeneric jm_setInitialScale_1 (this p1)))
(cl-defmethod jm_setInitialScale_1 ((this SimultaneousCompoundIndexAnimationInterfaceFactory) l_scaleProperties)
  (let ()
    (cl-block jreturn nil)))
(JR.inheritStatics "SimultaneousCompoundIndexAnimationInterfaceFactory" "AnimationInterfaceFactoryInterface")


(JR.classPackage "SimultaneousCompoundIndexAnimationInterfaceFactory" "org.allbinary.animation.compound")

