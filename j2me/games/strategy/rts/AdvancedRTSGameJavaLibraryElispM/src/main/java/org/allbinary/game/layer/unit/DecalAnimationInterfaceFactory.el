;;; -*- lexical-binding: t; -*-
;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2006 AllBinary 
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
;;;; package org.allbinary.game.layer.unit

(defclass DecalAnimationInterfaceFactory (JObject)
  ())

(defvar DecalAnimationInterfaceFactory.jcell_instance :jnone)
(defun DecalAnimationInterfaceFactory.jstatic_instance ()
  (when (eq DecalAnimationInterfaceFactory.jcell_instance :jnone) (setq DecalAnimationInterfaceFactory.jcell_instance nil) (setq DecalAnimationInterfaceFactory.jcell_instance (DecalAnimationInterfaceFactory.jnew_0)))
  DecalAnimationInterfaceFactory.jcell_instance)
(defun DecalAnimationInterfaceFactory.jset_instance (value) (setq DecalAnimationInterfaceFactory.jcell_instance value))
(gv-define-simple-setter DecalAnimationInterfaceFactory.jstatic_instance DecalAnimationInterfaceFactory.jset_instance)

(defun DecalAnimationInterfaceFactory.jnew_0 ()
  (let ((this (make-instance 'DecalAnimationInterfaceFactory)))
    (DecalAnimationInterfaceFactory.jinit_0 this)
    this))

(defun DecalAnimationInterfaceFactory.jinit_0 (this)
  this)

    
(defun DecalAnimationInterfaceFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (DecalAnimationInterfaceFactory.jstatic_instance)))))

    
(unless (fboundp 'jm_getAnimationFactory_2) (cl-defgeneric jm_getAnimationFactory_2 (this p1 p2)))
(cl-defmethod jm_getAnimationFactory_2 ((this DecalAnimationInterfaceFactory) l_basicGameResources l_basicColor)
  (let (l_animationInterfaceFactoryInterface)
    (cl-block jreturn
        (setf l_animationInterfaceFactoryInterface nil)
        (if (eq l_basicColor (slot-value (BasicColorFactory.jm_getInstance_0) 'f_RED))
            (progn
            (setf l_animationInterfaceFactoryInterface (jm_get_1 (FeaturedAnimationInterfaceFactoryInterfaceFactory.jm_getInstance_0) (slot-value l_basicGameResources 'f_RESOURCE))))
            (progn
            (setf l_animationInterfaceFactoryInterface (NullRotationAnimationFactory.jm_getFactoryInstance_0))))
        (cl-return-from jreturn l_animationInterfaceFactoryInterface))))


(JR.classPackage "DecalAnimationInterfaceFactory" "org.allbinary.game.layer.unit")

