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

(defclass AnimationInterfaceFactoryInterfaceComposite (JObject)
  ((f_animationInterfaceFactoryInterfaceArray :initform nil)))

(JR.registerInterfaces (quote AnimationInterfaceFactoryInterfaceComposite) (quote (AnimationInterfaceFactoryInterface )))

    
(defun AnimationInterfaceFactoryInterfaceComposite.jnew_1 (l_basicAnimationInterfaceFactoryInterfaceArray)
  (let ((this (make-instance 'AnimationInterfaceFactoryInterfaceComposite)))
    (AnimationInterfaceFactoryInterfaceComposite.jinit_1 this l_basicAnimationInterfaceFactoryInterfaceArray)
    this))

(defun AnimationInterfaceFactoryInterfaceComposite.jinit_1 (this l_basicAnimationInterfaceFactoryInterfaceArray)
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_animationInterfaceFactoryInterfaceArray) l_basicAnimationInterfaceFactoryInterfaceArray)))
  this)

    
(unless (fboundp 'jm_getInstance_1) (cl-defgeneric jm_getInstance_1 (this p1)))
(cl-defmethod jm_getInstance_1 ((this AnimationInterfaceFactoryInterfaceComposite) l_instanceId)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getInstance_1 (NullAnimationFactory.jm_getFactoryInstance_0) 0)))))

    
(unless (fboundp 'jm_getAnimationInterfaceFactoryInterfaceArray_0) (cl-defgeneric jm_getAnimationInterfaceFactoryInterfaceArray_0 (this)))
(cl-defmethod jm_getAnimationInterfaceFactoryInterfaceArray_0 ((this AnimationInterfaceFactoryInterfaceComposite))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_animationInterfaceFactoryInterfaceArray)))))

    
(unless (fboundp 'jm_setInitialScale_1) (cl-defgeneric jm_setInitialScale_1 (this p1)))
(cl-defmethod jm_setInitialScale_1 ((this AnimationInterfaceFactoryInterfaceComposite) l_scaleProperties)
  (let ()
    (cl-block jreturn nil)))
(JR.inheritStatics "AnimationInterfaceFactoryInterfaceComposite" "AnimationInterfaceFactoryInterface")


(JR.classPackage "AnimationInterfaceFactoryInterfaceComposite" "org.allbinary.animation")

