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

(defclass GameConfigurationTextInput (JObject)
  ((f_label :initform nil)
   (f_text :initform nil)))

(defvar GameConfigurationTextInput.jcell_hashtable :jnone)
(defun GameConfigurationTextInput.jstatic_hashtable ()
  (when (eq GameConfigurationTextInput.jcell_hashtable :jnone) (setq GameConfigurationTextInput.jcell_hashtable nil) (setq GameConfigurationTextInput.jcell_hashtable (jm_createHashtable_0 (StdUtil.jm_getInstance_0))))
  GameConfigurationTextInput.jcell_hashtable)
(defun GameConfigurationTextInput.jset_hashtable (value) (setq GameConfigurationTextInput.jcell_hashtable value))
(gv-define-simple-setter GameConfigurationTextInput.jstatic_hashtable GameConfigurationTextInput.jset_hashtable)

(defvar GameConfigurationTextInput.jcell_SIMULATOR_IP :jnone)
(defun GameConfigurationTextInput.jstatic_SIMULATOR_IP ()
  (when (eq GameConfigurationTextInput.jcell_SIMULATOR_IP :jnone) (setq GameConfigurationTextInput.jcell_SIMULATOR_IP nil) (setq GameConfigurationTextInput.jcell_SIMULATOR_IP (GameConfigurationTextInput.jnew_2 "IP: " "192.168.1.3")))
  GameConfigurationTextInput.jcell_SIMULATOR_IP)
(defun GameConfigurationTextInput.jset_SIMULATOR_IP (value) (setq GameConfigurationTextInput.jcell_SIMULATOR_IP value))
(gv-define-simple-setter GameConfigurationTextInput.jstatic_SIMULATOR_IP GameConfigurationTextInput.jset_SIMULATOR_IP)

(defvar GameConfigurationTextInput.jcell_SIMULATOR_PORT :jnone)
(defun GameConfigurationTextInput.jstatic_SIMULATOR_PORT ()
  (when (eq GameConfigurationTextInput.jcell_SIMULATOR_PORT :jnone) (setq GameConfigurationTextInput.jcell_SIMULATOR_PORT nil) (setq GameConfigurationTextInput.jcell_SIMULATOR_PORT (GameConfigurationTextInput.jnew_2 "Port: " "8010")))
  GameConfigurationTextInput.jcell_SIMULATOR_PORT)
(defun GameConfigurationTextInput.jset_SIMULATOR_PORT (value) (setq GameConfigurationTextInput.jcell_SIMULATOR_PORT value))
(gv-define-simple-setter GameConfigurationTextInput.jstatic_SIMULATOR_PORT GameConfigurationTextInput.jset_SIMULATOR_PORT)

    
(defun GameConfigurationTextInput.jnew_2 (l_label l_text)
  (let ((this (make-instance 'GameConfigurationTextInput)))
    (GameConfigurationTextInput.jinit_2 this l_label l_text)
    this))

(defun GameConfigurationTextInput.jinit_2 (this l_label l_text)
    (setf (slot-value this 'f_label) (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING))
    (setf (slot-value this 'f_text) (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING))
  (let ()
    (cl-block jreturn
        (jm_setText_1 this l_text)
        (jm_setLabel_1 this l_label)
        (jm_put_2 (GameConfigurationTextInput.jstatic_hashtable) (jm_getLabel_0 this) this)))
  this)

    
(defun GameConfigurationTextInput.jm_update_1 (l_textField)
  (let (l_anyType l_gameConfigurationTextInput)
    (cl-block jreturn
        (setf l_anyType (jm_getLabel_0 l_textField))
        (setf l_gameConfigurationTextInput (jm_get_1 (GameConfigurationTextInput.jstatic_hashtable) l_anyType))
        (jm_setText_1 l_gameConfigurationTextInput (jm_getString_0 l_textField)))))

    
(unless (fboundp 'jm_setText_1) (cl-defgeneric jm_setText_1 (this p1)))
(cl-defmethod jm_setText_1 ((this GameConfigurationTextInput) l_text)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_text) l_text))))

    
(unless (fboundp 'jm_getText_0) (cl-defgeneric jm_getText_0 (this)))
(cl-defmethod jm_getText_0 ((this GameConfigurationTextInput))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_text)))))

    
(unless (fboundp 'jm_setLabel_1) (cl-defgeneric jm_setLabel_1 (this p1)))
(cl-defmethod jm_setLabel_1 ((this GameConfigurationTextInput) l_label)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_label) l_label))))

    
(unless (fboundp 'jm_getLabel_0) (cl-defgeneric jm_getLabel_0 (this)))
(cl-defmethod jm_getLabel_0 ((this GameConfigurationTextInput))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_label)))))

    
(defun GameConfigurationTextInput.jm_getHashtable_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (GameConfigurationTextInput.jstatic_hashtable)))))


(JR.classPackage "GameConfigurationTextInput" "org.allbinary.game.configuration")

