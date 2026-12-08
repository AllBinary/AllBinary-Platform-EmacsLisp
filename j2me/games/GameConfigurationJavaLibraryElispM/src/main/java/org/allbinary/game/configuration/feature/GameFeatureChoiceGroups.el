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

(defclass GameFeatureChoiceGroups (JObject)
  ((f_hashtable :initform nil)))

(defvar GameFeatureChoiceGroups.jcell_gameFeatureChoiceGroupsExclusive :jnone)
(defun GameFeatureChoiceGroups.jstatic_gameFeatureChoiceGroupsExclusive ()
  (when (eq GameFeatureChoiceGroups.jcell_gameFeatureChoiceGroupsExclusive :jnone) (setq GameFeatureChoiceGroups.jcell_gameFeatureChoiceGroupsExclusive nil) (setq GameFeatureChoiceGroups.jcell_gameFeatureChoiceGroupsExclusive (GameFeatureChoiceGroups.jnew_0)))
  GameFeatureChoiceGroups.jcell_gameFeatureChoiceGroupsExclusive)
(defun GameFeatureChoiceGroups.jset_gameFeatureChoiceGroupsExclusive (value) (setq GameFeatureChoiceGroups.jcell_gameFeatureChoiceGroupsExclusive value))
(gv-define-simple-setter GameFeatureChoiceGroups.jstatic_gameFeatureChoiceGroupsExclusive GameFeatureChoiceGroups.jset_gameFeatureChoiceGroupsExclusive)

(defvar GameFeatureChoiceGroups.jcell_gameFeatureChoiceGroupsMultiple :jnone)
(defun GameFeatureChoiceGroups.jstatic_gameFeatureChoiceGroupsMultiple ()
  (when (eq GameFeatureChoiceGroups.jcell_gameFeatureChoiceGroupsMultiple :jnone) (setq GameFeatureChoiceGroups.jcell_gameFeatureChoiceGroupsMultiple nil) (setq GameFeatureChoiceGroups.jcell_gameFeatureChoiceGroupsMultiple (GameFeatureChoiceGroups.jnew_0)))
  GameFeatureChoiceGroups.jcell_gameFeatureChoiceGroupsMultiple)
(defun GameFeatureChoiceGroups.jset_gameFeatureChoiceGroupsMultiple (value) (setq GameFeatureChoiceGroups.jcell_gameFeatureChoiceGroupsMultiple value))
(gv-define-simple-setter GameFeatureChoiceGroups.jstatic_gameFeatureChoiceGroupsMultiple GameFeatureChoiceGroups.jset_gameFeatureChoiceGroupsMultiple)

    
(defun GameFeatureChoiceGroups.jnew_0 ()
  (let ((this (make-instance 'GameFeatureChoiceGroups)))
    (GameFeatureChoiceGroups.jinit_0 this)
    this))

(defun GameFeatureChoiceGroups.jinit_0 (this)
    (setf (slot-value this 'f_hashtable) (jm_createHashtable_0 (StdUtil.jm_getInstance_0)))
  (let ()
    (cl-block jreturn nil))
  this)

    
(defun GameFeatureChoiceGroups.jm_getExclusiveInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (GameFeatureChoiceGroups.jstatic_gameFeatureChoiceGroupsExclusive)))))

    
(defun GameFeatureChoiceGroups.jm_getMultipleInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (GameFeatureChoiceGroups.jstatic_gameFeatureChoiceGroupsMultiple)))))

    
(unless (fboundp 'jm_get_0) (cl-defgeneric jm_get_0 (this)))
(cl-defmethod jm_get_0 ((this GameFeatureChoiceGroups))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_hashtable)))))

    
(unless (fboundp 'jm_add_2) (cl-defgeneric jm_add_2 (this p1 p2)))
(cl-defmethod jm_add_2 ((this GameFeatureChoiceGroups) l_name l_list)
  (let ()
    (cl-block jreturn
        (jm_put_2 (JR.lexicalField this 'f_hashtable) l_name l_list))))


(JR.classPackage "GameFeatureChoiceGroups" "org.allbinary.game.configuration.feature")

