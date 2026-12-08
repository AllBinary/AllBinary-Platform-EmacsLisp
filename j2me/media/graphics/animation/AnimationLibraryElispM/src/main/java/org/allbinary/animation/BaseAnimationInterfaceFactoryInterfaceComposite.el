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

(defclass BaseAnimationInterfaceFactoryInterfaceComposite (JObject)
  ((f_basicAnimationInterfaceFactoryInterfaceArray :initform nil)))

(JR.registerInterfaces (quote BaseAnimationInterfaceFactoryInterfaceComposite) (quote (AnimationInterfaceFactoryInterface )))

    
(defun BaseAnimationInterfaceFactoryInterfaceComposite.jnew_1 (l_basicAnimationInterfaceFactoryInterfaceArray)
  (let ((this (make-instance 'BaseAnimationInterfaceFactoryInterfaceComposite)))
    (BaseAnimationInterfaceFactoryInterfaceComposite.jinit_1 this l_basicAnimationInterfaceFactoryInterfaceArray)
    this))

(defun BaseAnimationInterfaceFactoryInterfaceComposite.jinit_1 (this l_basicAnimationInterfaceFactoryInterfaceArray)
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_basicAnimationInterfaceFactoryInterfaceArray) l_basicAnimationInterfaceFactoryInterfaceArray)))
  this)

    
(unless (fboundp 'jm_getInstance_1) (cl-defgeneric jm_getInstance_1 (this p1)))
(cl-defmethod jm_getInstance_1 ((this BaseAnimationInterfaceFactoryInterfaceComposite) l_instanceId)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getInstance_1 (NullAnimationFactory.jm_getFactoryInstance_0) 0)))))

    
(unless (fboundp 'jm_getBasicAnimationInterfaceFactoryInterfaceArray_0) (cl-defgeneric jm_getBasicAnimationInterfaceFactoryInterfaceArray_0 (this)))
(cl-defmethod jm_getBasicAnimationInterfaceFactoryInterfaceArray_0 ((this BaseAnimationInterfaceFactoryInterfaceComposite))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_basicAnimationInterfaceFactoryInterfaceArray)))))

    
(unless (fboundp 'jm_setBasicAnimationInterfaceFactoryInterfaceArray_1) (cl-defgeneric jm_setBasicAnimationInterfaceFactoryInterfaceArray_1 (this p1)))
(cl-defmethod jm_setBasicAnimationInterfaceFactoryInterfaceArray_1 ((this BaseAnimationInterfaceFactoryInterfaceComposite) l_basicAnimationInterfaceFactoryInterfaceArray)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_basicAnimationInterfaceFactoryInterfaceArray) l_basicAnimationInterfaceFactoryInterfaceArray))))

    
(unless (fboundp 'jm_setInitialScale_1) (cl-defgeneric jm_setInitialScale_1 (this p1)))
(cl-defmethod jm_setInitialScale_1 ((this BaseAnimationInterfaceFactoryInterfaceComposite) l_scaleProperties)
  (let ()
    (cl-block jreturn nil)))
(JR.inheritStatics "BaseAnimationInterfaceFactoryInterfaceComposite" "AnimationInterfaceFactoryInterface")


(JR.classPackage "BaseAnimationInterfaceFactoryInterfaceComposite" "org.allbinary.animation")

