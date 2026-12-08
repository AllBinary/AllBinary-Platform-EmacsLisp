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
;;;; package org.allbinary.game.configuration

(defclass GameConfigurationSingleton (JObject)
  ((f_list :initform nil)
   (f_hashtable :initform nil)))

(defvar GameConfigurationSingleton.jcell_SINGLETON :jnone)
(defun GameConfigurationSingleton.jstatic_SINGLETON ()
  (when (eq GameConfigurationSingleton.jcell_SINGLETON :jnone) (setq GameConfigurationSingleton.jcell_SINGLETON nil) (setq GameConfigurationSingleton.jcell_SINGLETON (GameConfigurationSingleton.jnew_0)))
  GameConfigurationSingleton.jcell_SINGLETON)
(defun GameConfigurationSingleton.jset_SINGLETON (value) (setq GameConfigurationSingleton.jcell_SINGLETON value))
(gv-define-simple-setter GameConfigurationSingleton.jstatic_SINGLETON GameConfigurationSingleton.jset_SINGLETON)

    
(defun GameConfigurationSingleton.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (GameConfigurationSingleton.jstatic_SINGLETON)))))

    
(defun GameConfigurationSingleton.jnew_0 ()
  (let ((this (make-instance 'GameConfigurationSingleton)))
    (GameConfigurationSingleton.jinit_0 this)
    this))

(defun GameConfigurationSingleton.jinit_0 (this)
    
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_list) (BasicArrayListD.jnew_0))
        (setf (JR.lexicalField this 'f_hashtable) (jm_createHashtable_0 (StdUtil.jm_getInstance_0)))))
  this)

    
(unless (fboundp 'jm_getInstanceByName_1) (cl-defgeneric jm_getInstanceByName_1 (this p1)))
(cl-defmethod jm_getInstanceByName_1 ((this GameConfigurationSingleton) l_name)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_get_1 (JR.lexicalField this 'f_hashtable) l_name)))))

    
(unless (fboundp 'jm_getOptionsBasicArrayList_0) (cl-defgeneric jm_getOptionsBasicArrayList_0 (this)))
(cl-defmethod jm_getOptionsBasicArrayList_0 ((this GameConfigurationSingleton))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_list)))))

    
(unless (fboundp 'jm_add_1) (cl-defgeneric jm_add_1 (this p1)))
(cl-defmethod jm_add_1 ((this GameConfigurationSingleton) l_gameConfiguration)
  (let ()
    (cl-block jreturn
        (jm_add_1 (JR.lexicalField this 'f_list) l_gameConfiguration))))

    
(unless (fboundp 'jm_getHashtable_0) (cl-defgeneric jm_getHashtable_0 (this)))
(cl-defmethod jm_getHashtable_0 ((this GameConfigurationSingleton))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_hashtable)))))


(JR.classPackage "GameConfigurationSingleton" "org.allbinary.game.configuration")

