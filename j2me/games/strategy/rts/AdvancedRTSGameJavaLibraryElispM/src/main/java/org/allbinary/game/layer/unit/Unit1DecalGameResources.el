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

(defclass Unit1DecalGameResources (BasicGameResources)
  ())

(defvar Unit1DecalGameResources.jcell_instance :jnone)
(defun Unit1DecalGameResources.jstatic_instance ()
  (when (eq Unit1DecalGameResources.jcell_instance :jnone) (setq Unit1DecalGameResources.jcell_instance nil) (setq Unit1DecalGameResources.jcell_instance (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT)))
  Unit1DecalGameResources.jcell_instance)
(defun Unit1DecalGameResources.jset_instance (value) (setq Unit1DecalGameResources.jcell_instance value))
(gv-define-simple-setter Unit1DecalGameResources.jstatic_instance Unit1DecalGameResources.jset_instance)

    
(defun Unit1DecalGameResources.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (if (eq (Unit1DecalGameResources.jstatic_instance) (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT))
            (progn
            (setf (Unit1DecalGameResources.jstatic_instance) (Unit1DecalGameResources.jnew_0))))
        (cl-return-from jreturn (Unit1DecalGameResources.jstatic_instance)))))

    
(defun Unit1DecalGameResources.jnew_0 ()
  (let ((this (make-instance 'Unit1DecalGameResources)))
    (Unit1DecalGameResources.jinit_0 this)
    this))

(defun Unit1DecalGameResources.jinit_0 (this)
  (JR.superInit "BasicGameResources" 0 this)
  (let (l_ROOT l_SMALL l_MEDIUM l_SIZE_FOUR l_SIZE_FIVE l_SIZE_SIX l_SIZE)
    (cl-block jreturn
        (setf l_ROOT "/unit_decal")
        (setf l_SMALL "_20_by_20.png")
        (setf l_MEDIUM l_SMALL)
        (setf l_SIZE_FOUR l_SMALL)
        (setf l_SIZE_FIVE l_SMALL)
        (setf l_SIZE_SIX l_SMALL)
        (setf l_SIZE (vector l_SMALL l_MEDIUM l_SIZE_FOUR l_SIZE_FIVE l_SIZE_SIX))
        (JR.superCall (quote BasicGameResources) (function jm_init_2) this l_ROOT l_SIZE)))
  this)

    
(unless (fboundp 'jm_append_2) (cl-defgeneric jm_append_2 (this p1 p2)))
(cl-defmethod jm_append_2 ((this Unit1DecalGameResources) l_ROOT l_sizeString)
  (let ()
    (cl-block jreturn
        (JR.superCall (quote BasicGameResources) (function jm_append_2) this l_ROOT l_sizeString))))

    
(unless (fboundp 'jm_getString_0) (cl-defgeneric jm_getString_0 (this)))
(cl-defmethod jm_getString_0 ((this Unit1DecalGameResources))
  (let ()
    (cl-block jreturn
        (if (AndroidUtil.jm_isAndroid_0)
            (progn
            (cl-return-from jreturn (jm_getStringForFeature_1 (GameGraphicsResourceUtil.jm_getInstance_0) (slot-value (GraphicsFeatureFactory.jm_getInstance_0) 'f_SPRITE_QUARTER_ROTATION_GRAPHICS))))
            (progn
            (cl-return-from jreturn (JR.superCall (quote BasicGameResources) (function jm_getString_0) this)))))))
(JR.inheritStatics "Unit1DecalGameResources" "BasicGameResources")


(JR.classPackage "Unit1DecalGameResources" "org.allbinary.game.layer.unit")

