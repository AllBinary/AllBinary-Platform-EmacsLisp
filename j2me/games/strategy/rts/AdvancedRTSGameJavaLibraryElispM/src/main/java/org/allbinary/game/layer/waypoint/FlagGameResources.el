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
;;;; package org.allbinary.game.layer.waypoint

(defclass FlagGameResources (BasicGameResources)
  ((f_NAME :initform nil)
   (f_RESOURCE_ICON_ANIMATION :initform nil)
   (f_RESOURCE_ICON_BUILD :initform nil)
   (f_RESOURCE_ICON :initform nil)
   (f_ICON_SIZE :initform nil)))

(defvar FlagGameResources.jcell_ICON :jnone)
(defun FlagGameResources.jstatic_ICON ()
  (when (eq FlagGameResources.jcell_ICON :jnone) (setq FlagGameResources.jcell_ICON nil) (setq FlagGameResources.jcell_ICON "_icon"))
  FlagGameResources.jcell_ICON)
(defun FlagGameResources.jset_ICON (value) (setq FlagGameResources.jcell_ICON value))
(gv-define-simple-setter FlagGameResources.jstatic_ICON FlagGameResources.jset_ICON)

(defvar FlagGameResources.jcell_BUILD :jnone)
(defun FlagGameResources.jstatic_BUILD ()
  (when (eq FlagGameResources.jcell_BUILD :jnone) (setq FlagGameResources.jcell_BUILD nil) (setq FlagGameResources.jcell_BUILD "_build"))
  FlagGameResources.jcell_BUILD)
(defun FlagGameResources.jset_BUILD (value) (setq FlagGameResources.jcell_BUILD value))
(gv-define-simple-setter FlagGameResources.jstatic_BUILD FlagGameResources.jset_BUILD)

(defvar FlagGameResources.jcell_DESTROY :jnone)
(defun FlagGameResources.jstatic_DESTROY ()
  (when (eq FlagGameResources.jcell_DESTROY :jnone) (setq FlagGameResources.jcell_DESTROY nil) (setq FlagGameResources.jcell_DESTROY "_destroy"))
  FlagGameResources.jcell_DESTROY)
(defun FlagGameResources.jset_DESTROY (value) (setq FlagGameResources.jcell_DESTROY value))
(gv-define-simple-setter FlagGameResources.jstatic_DESTROY FlagGameResources.jset_DESTROY)

(defvar FlagGameResources.jcell_ICON_BUILD :jnone)
(defun FlagGameResources.jstatic_ICON_BUILD ()
  (when (eq FlagGameResources.jcell_ICON_BUILD :jnone) (setq FlagGameResources.jcell_ICON_BUILD nil) (setq FlagGameResources.jcell_ICON_BUILD (JR.concat "_icon" (FlagGameResources.jstatic_BUILD))))
  FlagGameResources.jcell_ICON_BUILD)
(defun FlagGameResources.jset_ICON_BUILD (value) (setq FlagGameResources.jcell_ICON_BUILD value))
(gv-define-simple-setter FlagGameResources.jstatic_ICON_BUILD FlagGameResources.jset_ICON_BUILD)

    
(defun FlagGameResources.jnew_0 ()
  (let ((this (make-instance 'FlagGameResources)))
    (FlagGameResources.jinit_0 this)
    this))

(defun FlagGameResources.jinit_0 (this)
  (JR.superInit "BasicGameResources" 0 this)
    (setf (slot-value this 'f_NAME) (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING))
    (setf (slot-value this 'f_RESOURCE_ICON_ANIMATION) (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING))
    (setf (slot-value this 'f_RESOURCE_ICON_BUILD) (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING))
    (setf (slot-value this 'f_RESOURCE_ICON) (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING))
    (setf (slot-value this 'f_ICON_SIZE) "_64_by_64.png")
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_append_2) (cl-defgeneric jm_append_2 (this p1 p2)))
(cl-defmethod jm_append_2 ((this FlagGameResources) l_ROOT l_sizeString)
  (let (l_string)
    (cl-block jreturn
        (JR.superCall (quote BasicGameResources) (function jm_append_2) this l_ROOT l_sizeString)
        (setf l_string (jm_getName_0 (GameGraphicsResourceUtil.jm_getInstance_0)))
        (jm_delete_2 (BasicGameResources.jstatic_stringBuffer) 0 (jm_length_0 (BasicGameResources.jstatic_stringBuffer)))
        (jm_append_1 (BasicGameResources.jstatic_stringBuffer) l_ROOT)
        (jm_append_1 (BasicGameResources.jstatic_stringBuffer) (FlagGameResources.jstatic_DESTROY))
        (jm_append_1 (BasicGameResources.jstatic_stringBuffer) l_string)
        (jm_append_1 (BasicGameResources.jstatic_stringBuffer) l_sizeString)
        (setf (JR.lexicalField this 'f_RESOURCE_DESTROY) (JR.toString (BasicGameResources.jstatic_stringBuffer)))
        (jm_delete_2 (BasicGameResources.jstatic_stringBuffer) 0 (jm_length_0 (BasicGameResources.jstatic_stringBuffer)))
        (jm_append_1 (BasicGameResources.jstatic_stringBuffer) (FlagGameResources.jstatic_ICON))
        (jm_append_1 (BasicGameResources.jstatic_stringBuffer) l_ROOT)
        (setf (JR.lexicalField this 'f_RESOURCE_ICON_ANIMATION) (JR.toString (BasicGameResources.jstatic_stringBuffer)))
        (jm_delete_2 (BasicGameResources.jstatic_stringBuffer) 0 (jm_length_0 (BasicGameResources.jstatic_stringBuffer)))
        (jm_append_1 (BasicGameResources.jstatic_stringBuffer) l_ROOT)
        (jm_append_1 (BasicGameResources.jstatic_stringBuffer) (FlagGameResources.jstatic_ICON))
        (jm_append_1 (BasicGameResources.jstatic_stringBuffer) l_string)
        (jm_append_1 (BasicGameResources.jstatic_stringBuffer) (JR.lexicalField this 'f_ICON_SIZE))
        (setf (JR.lexicalField this 'f_RESOURCE_ICON) (JR.toString (BasicGameResources.jstatic_stringBuffer)))
        (jm_delete_2 (BasicGameResources.jstatic_stringBuffer) 0 (jm_length_0 (BasicGameResources.jstatic_stringBuffer)))
        (jm_append_1 (BasicGameResources.jstatic_stringBuffer) l_ROOT)
        (jm_append_1 (BasicGameResources.jstatic_stringBuffer) (FlagGameResources.jstatic_ICON_BUILD))
        (jm_append_1 (BasicGameResources.jstatic_stringBuffer) l_string)
        (jm_append_1 (BasicGameResources.jstatic_stringBuffer) (JR.lexicalField this 'f_ICON_SIZE))
        (setf (JR.lexicalField this 'f_RESOURCE_ICON_BUILD) (JR.toString (BasicGameResources.jstatic_stringBuffer))))))
(JR.inheritStatics "FlagGameResources" "BasicGameResources")


(JR.classPackage "FlagGameResources" "org.allbinary.game.layer.waypoint")

