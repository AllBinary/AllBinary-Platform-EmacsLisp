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
;;;; package org.allbinary.game.configuration.feature

(defclass InGameFeatureChoiceGroups (JObject)
  ((f_hashtable :initform nil)))

(defvar InGameFeatureChoiceGroups.jcell_gameFeatureChoiceGroupsExclusive :jnone)
(defun InGameFeatureChoiceGroups.jstatic_gameFeatureChoiceGroupsExclusive ()
  (when (eq InGameFeatureChoiceGroups.jcell_gameFeatureChoiceGroupsExclusive :jnone) (setq InGameFeatureChoiceGroups.jcell_gameFeatureChoiceGroupsExclusive nil) (setq InGameFeatureChoiceGroups.jcell_gameFeatureChoiceGroupsExclusive (InGameFeatureChoiceGroups.jnew_0)))
  InGameFeatureChoiceGroups.jcell_gameFeatureChoiceGroupsExclusive)
(defun InGameFeatureChoiceGroups.jset_gameFeatureChoiceGroupsExclusive (value) (setq InGameFeatureChoiceGroups.jcell_gameFeatureChoiceGroupsExclusive value))
(gv-define-simple-setter InGameFeatureChoiceGroups.jstatic_gameFeatureChoiceGroupsExclusive InGameFeatureChoiceGroups.jset_gameFeatureChoiceGroupsExclusive)

(defvar InGameFeatureChoiceGroups.jcell_gameFeatureChoiceGroupsMultiple :jnone)
(defun InGameFeatureChoiceGroups.jstatic_gameFeatureChoiceGroupsMultiple ()
  (when (eq InGameFeatureChoiceGroups.jcell_gameFeatureChoiceGroupsMultiple :jnone) (setq InGameFeatureChoiceGroups.jcell_gameFeatureChoiceGroupsMultiple nil) (setq InGameFeatureChoiceGroups.jcell_gameFeatureChoiceGroupsMultiple (InGameFeatureChoiceGroups.jnew_0)))
  InGameFeatureChoiceGroups.jcell_gameFeatureChoiceGroupsMultiple)
(defun InGameFeatureChoiceGroups.jset_gameFeatureChoiceGroupsMultiple (value) (setq InGameFeatureChoiceGroups.jcell_gameFeatureChoiceGroupsMultiple value))
(gv-define-simple-setter InGameFeatureChoiceGroups.jstatic_gameFeatureChoiceGroupsMultiple InGameFeatureChoiceGroups.jset_gameFeatureChoiceGroupsMultiple)

    
(defun InGameFeatureChoiceGroups.jnew_0 ()
  (let ((this (make-instance 'InGameFeatureChoiceGroups)))
    (InGameFeatureChoiceGroups.jinit_0 this)
    this))

(defun InGameFeatureChoiceGroups.jinit_0 (this)
    (setf (slot-value this 'f_hashtable) (jm_createHashtable_0 (StdUtil.jm_getInstance_0)))
  (let ()
    (cl-block jreturn nil))
  this)

    
(defun InGameFeatureChoiceGroups.jm_getExclusiveInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (InGameFeatureChoiceGroups.jstatic_gameFeatureChoiceGroupsExclusive)))))

    
(defun InGameFeatureChoiceGroups.jm_getMultipleInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (InGameFeatureChoiceGroups.jstatic_gameFeatureChoiceGroupsMultiple)))))

    
(unless (fboundp 'jm_get_0) (cl-defgeneric jm_get_0 (this)))
(cl-defmethod jm_get_0 ((this InGameFeatureChoiceGroups))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_hashtable)))))

    
(unless (fboundp 'jm_add_2) (cl-defgeneric jm_add_2 (this p1 p2)))
(cl-defmethod jm_add_2 ((this InGameFeatureChoiceGroups) l_name l_list)
  (let ()
    (cl-block jreturn
        (jm_put_2 (JR.lexicalField this 'f_hashtable) l_name l_list))))


(JR.classPackage "InGameFeatureChoiceGroups" "org.allbinary.game.configuration.feature")

