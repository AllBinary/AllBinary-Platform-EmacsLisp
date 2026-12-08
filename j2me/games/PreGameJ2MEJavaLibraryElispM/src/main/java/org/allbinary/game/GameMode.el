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
;;;; package org.allbinary.game

(defclass GameMode (JObject)
  ((f_name :initform nil)))

(defvar GameMode.jcell_NONE :jnone)
(defun GameMode.jstatic_NONE ()
  (when (eq GameMode.jcell_NONE :jnone) (setq GameMode.jcell_NONE nil) (setq GameMode.jcell_NONE (GameMode.jnew_1 (slot-value (StringUtil.jm_getInstance_0) 'f_NULL_STRING))))
  GameMode.jcell_NONE)
(defun GameMode.jset_NONE (value) (setq GameMode.jcell_NONE value))
(gv-define-simple-setter GameMode.jstatic_NONE GameMode.jset_NONE)

(defvar GameMode.jcell_SERVER :jnone)
(defun GameMode.jstatic_SERVER ()
  (when (eq GameMode.jcell_SERVER :jnone) (setq GameMode.jcell_SERVER nil) (setq GameMode.jcell_SERVER (GameMode.jnew_1 "Server")))
  GameMode.jcell_SERVER)
(defun GameMode.jset_SERVER (value) (setq GameMode.jcell_SERVER value))
(gv-define-simple-setter GameMode.jstatic_SERVER GameMode.jset_SERVER)

(defvar GameMode.jcell_CLIENT :jnone)
(defun GameMode.jstatic_CLIENT ()
  (when (eq GameMode.jcell_CLIENT :jnone) (setq GameMode.jcell_CLIENT nil) (setq GameMode.jcell_CLIENT (GameMode.jnew_1 "Client")))
  GameMode.jcell_CLIENT)
(defun GameMode.jset_CLIENT (value) (setq GameMode.jcell_CLIENT value))
(gv-define-simple-setter GameMode.jstatic_CLIENT GameMode.jset_CLIENT)

    
(defun GameMode.jnew_1 (l_name)
  (let ((this (make-instance 'GameMode)))
    (GameMode.jinit_1 this l_name)
    this))

(defun GameMode.jinit_1 (this l_name)
    (setf (slot-value this 'f_name) (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING))
  (let ()
    (cl-block jreturn
        (jm_setName_1 this l_name)))
  this)

    
(unless (fboundp 'jm_setName_1) (cl-defgeneric jm_setName_1 (this p1)))
(cl-defmethod jm_setName_1 ((this GameMode) l_name)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_name) l_name))))

    
(unless (fboundp 'jm_getName_0) (cl-defgeneric jm_getName_0 (this)))
(cl-defmethod jm_getName_0 ((this GameMode))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_name)))))

    
(unless (fboundp 'jm_toString_0) (cl-defgeneric jm_toString_0 (this)))
(cl-defmethod jm_toString_0 ((this GameMode))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getName_0 this)))))


(JR.classPackage "GameMode" "org.allbinary.game")

