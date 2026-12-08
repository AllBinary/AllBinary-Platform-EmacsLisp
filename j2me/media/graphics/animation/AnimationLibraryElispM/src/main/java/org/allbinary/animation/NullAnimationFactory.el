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

(defclass NullAnimationFactory (JObject)
  ((f_NULL_ANIMATION :initform nil)
   (f_EMPTY_ARRAY :initform nil)))

(JR.registerInterfaces (quote NullAnimationFactory) (quote (AnimationInterfaceFactoryInterface ProceduralAnimationInterfaceFactoryInterface )))

(defvar NullAnimationFactory.jcell_NULL_NOT_FOR_USE_ANIMATION_FACTORY :jnone)
(defun NullAnimationFactory.jstatic_NULL_NOT_FOR_USE_ANIMATION_FACTORY ()
  (when (eq NullAnimationFactory.jcell_NULL_NOT_FOR_USE_ANIMATION_FACTORY :jnone) (setq NullAnimationFactory.jcell_NULL_NOT_FOR_USE_ANIMATION_FACTORY nil) (setq NullAnimationFactory.jcell_NULL_NOT_FOR_USE_ANIMATION_FACTORY (NullAnimationFactory.jnew_0)))
  NullAnimationFactory.jcell_NULL_NOT_FOR_USE_ANIMATION_FACTORY)
(defun NullAnimationFactory.jset_NULL_NOT_FOR_USE_ANIMATION_FACTORY (value) (setq NullAnimationFactory.jcell_NULL_NOT_FOR_USE_ANIMATION_FACTORY value))
(gv-define-simple-setter NullAnimationFactory.jstatic_NULL_NOT_FOR_USE_ANIMATION_FACTORY NullAnimationFactory.jset_NULL_NOT_FOR_USE_ANIMATION_FACTORY)

(defvar NullAnimationFactory.jcell_NULL_ANIMATION_FACTORY :jnone)
(defun NullAnimationFactory.jstatic_NULL_ANIMATION_FACTORY ()
  (when (eq NullAnimationFactory.jcell_NULL_ANIMATION_FACTORY :jnone) (setq NullAnimationFactory.jcell_NULL_ANIMATION_FACTORY nil) (setq NullAnimationFactory.jcell_NULL_ANIMATION_FACTORY (NullAnimationFactory.jnew_0)))
  NullAnimationFactory.jcell_NULL_ANIMATION_FACTORY)
(defun NullAnimationFactory.jset_NULL_ANIMATION_FACTORY (value) (setq NullAnimationFactory.jcell_NULL_ANIMATION_FACTORY value))
(gv-define-simple-setter NullAnimationFactory.jstatic_NULL_ANIMATION_FACTORY NullAnimationFactory.jset_NULL_ANIMATION_FACTORY)

    
(defun NullAnimationFactory.jnew_0 ()
  (let ((this (make-instance 'NullAnimationFactory)))
    (NullAnimationFactory.jinit_0 this)
    this))

(defun NullAnimationFactory.jinit_0 (this)
    (setf (slot-value this 'f_NULL_ANIMATION) (let ((janon (make-instance 'JAnonymous_org_allbinary_animation_NullAnimationFactory_1))) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf l_graphics l_x l_y) 
  (let ()
    (cl-block jreturn nil))))) (JR.superInit "Animation" 0 janon ) janon))
    (setf (slot-value this 'f_EMPTY_ARRAY) (JR.newArray nil 0))
  (let ()
    (cl-block jreturn nil))
  this)

    
(defun NullAnimationFactory.jm_getFactoryInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (NullAnimationFactory.jstatic_NULL_ANIMATION_FACTORY)))))

    
(unless (fboundp 'jm_getInstance_1) (cl-defgeneric jm_getInstance_1 (this p1)))
(cl-defmethod jm_getInstance_1 ((this NullAnimationFactory) l_instanceId)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_NULL_ANIMATION)))))

    
(unless (fboundp 'jm_getInstanceAnimation_1) (cl-defgeneric jm_getInstanceAnimation_1 (this p1)))
(cl-defmethod jm_getInstanceAnimation_1 ((this NullAnimationFactory) l_animationInterface)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_NULL_ANIMATION)))))

    
(unless (fboundp 'jm_setInitialScale_1) (cl-defgeneric jm_setInitialScale_1 (this p1)))
(cl-defmethod jm_setInitialScale_1 ((this NullAnimationFactory) l_scaleProperties)
  (let ()
    (cl-block jreturn nil)))
(JR.inheritStatics "NullAnimationFactory" "AnimationInterfaceFactoryInterface")
(JR.inheritStatics "NullAnimationFactory" "ProceduralAnimationInterfaceFactoryInterface")


(JR.classPackage "NullAnimationFactory" "org.allbinary.animation")

(defclass JAnonymous_org_allbinary_animation_NullAnimationFactory_1 (Animation) ((jcallbacks :initform [])))
(JR.defmethod jm_paintXY_3 ((this JAnonymous_org_allbinary_animation_NullAnimationFactory_1) l_graphics l_x l_y) (funcall (aref (slot-value this 'jcallbacks) 0) this l_graphics l_x l_y))

