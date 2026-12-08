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
;;;; package org.allbinary.game.resource

(defclass FeatureResourceInitializationUtil (JObject)
  ((f_logUtil :initform nil)))

(defvar FeatureResourceInitializationUtil.jcell_instance :jnone)
(defun FeatureResourceInitializationUtil.jstatic_instance ()
  (when (eq FeatureResourceInitializationUtil.jcell_instance :jnone) (setq FeatureResourceInitializationUtil.jcell_instance nil) (setq FeatureResourceInitializationUtil.jcell_instance (FeatureResourceInitializationUtil.jnew_0)))
  FeatureResourceInitializationUtil.jcell_instance)
(defun FeatureResourceInitializationUtil.jset_instance (value) (setq FeatureResourceInitializationUtil.jcell_instance value))
(gv-define-simple-setter FeatureResourceInitializationUtil.jstatic_instance FeatureResourceInitializationUtil.jset_instance)

(defun FeatureResourceInitializationUtil.jnew_0 ()
  (let ((this (make-instance 'FeatureResourceInitializationUtil)))
    (FeatureResourceInitializationUtil.jinit_0 this)
    this))

(defun FeatureResourceInitializationUtil.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
  this)

    
(defun FeatureResourceInitializationUtil.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (FeatureResourceInitializationUtil.jstatic_instance)))))

    
(unless (fboundp 'jm_init_1) (cl-defgeneric jm_init_1 (this p1)))
(cl-defmethod jm_init_1 ((this FeatureResourceInitializationUtil) l_level)
  (let (l_commonStrings l_featuredResourceFactory)
    (cl-block jreturn
        (setf l_commonStrings (CommonStrings.jm_getInstance_0))
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value l_commonStrings 'f_START) this (slot-value l_commonStrings 'f_INIT))
        (setf l_featuredResourceFactory (FeaturedAnimationInterfaceFactoryInterfaceFactory.jm_getInstance_0))
        (jm_init_1 l_featuredResourceFactory l_level)
        (jm_init_1 (FeaturedResourceRelativeRelationshipFactory.jm_getInstance_0) l_level))))


(JR.classPackage "FeatureResourceInitializationUtil" "org.allbinary.game.resource")

