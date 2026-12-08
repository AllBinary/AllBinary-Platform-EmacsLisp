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

(defclass NullIndexedAnimationFactory (JObject)
  ((f_NULL_ANIMATION :initform nil)))

(JR.registerInterfaces (quote NullIndexedAnimationFactory) (quote (AnimationInterfaceFactoryInterface ProceduralAnimationInterfaceFactoryInterface )))

(defvar NullIndexedAnimationFactory.jcell_NULL_INDEXED_ANIMATION_ARRAY :jnone)
(defun NullIndexedAnimationFactory.jstatic_NULL_INDEXED_ANIMATION_ARRAY ()
  (when (eq NullIndexedAnimationFactory.jcell_NULL_INDEXED_ANIMATION_ARRAY :jnone) (setq NullIndexedAnimationFactory.jcell_NULL_INDEXED_ANIMATION_ARRAY nil) (setq NullIndexedAnimationFactory.jcell_NULL_INDEXED_ANIMATION_ARRAY (JR.newArray nil 0)))
  NullIndexedAnimationFactory.jcell_NULL_INDEXED_ANIMATION_ARRAY)
(defun NullIndexedAnimationFactory.jset_NULL_INDEXED_ANIMATION_ARRAY (value) (setq NullIndexedAnimationFactory.jcell_NULL_INDEXED_ANIMATION_ARRAY value))
(gv-define-simple-setter NullIndexedAnimationFactory.jstatic_NULL_INDEXED_ANIMATION_ARRAY NullIndexedAnimationFactory.jset_NULL_INDEXED_ANIMATION_ARRAY)

(defvar NullIndexedAnimationFactory.jcell_NULL_INDEXED_ANIMATION_FACTORY :jnone)
(defun NullIndexedAnimationFactory.jstatic_NULL_INDEXED_ANIMATION_FACTORY ()
  (when (eq NullIndexedAnimationFactory.jcell_NULL_INDEXED_ANIMATION_FACTORY :jnone) (setq NullIndexedAnimationFactory.jcell_NULL_INDEXED_ANIMATION_FACTORY nil) (setq NullIndexedAnimationFactory.jcell_NULL_INDEXED_ANIMATION_FACTORY (NullIndexedAnimationFactory.jnew_0)))
  NullIndexedAnimationFactory.jcell_NULL_INDEXED_ANIMATION_FACTORY)
(defun NullIndexedAnimationFactory.jset_NULL_INDEXED_ANIMATION_FACTORY (value) (setq NullIndexedAnimationFactory.jcell_NULL_INDEXED_ANIMATION_FACTORY value))
(gv-define-simple-setter NullIndexedAnimationFactory.jstatic_NULL_INDEXED_ANIMATION_FACTORY NullIndexedAnimationFactory.jset_NULL_INDEXED_ANIMATION_FACTORY)

    
(defun NullIndexedAnimationFactory.jnew_0 ()
  (let ((this (make-instance 'NullIndexedAnimationFactory)))
    (NullIndexedAnimationFactory.jinit_0 this)
    this))

(defun NullIndexedAnimationFactory.jinit_0 (this)
    (setf (slot-value this 'f_NULL_ANIMATION) (NullIndexedAnimationInner.jnew_0))
  (let ()
    (cl-block jreturn nil))
  this)

    
(defun NullIndexedAnimationFactory.jm_getFactoryInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (NullIndexedAnimationFactory.jstatic_NULL_INDEXED_ANIMATION_FACTORY)))))

    
(unless (fboundp 'jm_getInstance_1) (cl-defgeneric jm_getInstance_1 (this p1)))
(cl-defmethod jm_getInstance_1 ((this NullIndexedAnimationFactory) l_instanceId)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_NULL_ANIMATION)))))

    
(unless (fboundp 'jm_getInstanceAnimation_1) (cl-defgeneric jm_getInstanceAnimation_1 (this p1)))
(cl-defmethod jm_getInstanceAnimation_1 ((this NullIndexedAnimationFactory) l_animationInterface)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_NULL_ANIMATION)))))

    
(unless (fboundp 'jm_setInitialScale_1) (cl-defgeneric jm_setInitialScale_1 (this p1)))
(cl-defmethod jm_setInitialScale_1 ((this NullIndexedAnimationFactory) l_scaleProperties)
  (let ()
    (cl-block jreturn nil)))
(JR.inheritStatics "NullIndexedAnimationFactory" "AnimationInterfaceFactoryInterface")
(JR.inheritStatics "NullIndexedAnimationFactory" "ProceduralAnimationInterfaceFactoryInterface")


(JR.classPackage "NullIndexedAnimationFactory" "org.allbinary.animation")

