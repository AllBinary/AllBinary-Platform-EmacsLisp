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
;;;; package org.allbinary.input.automation.actions.script

(defclass ProfileActionScriptItem (DefaultMutableTreeNode)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)
   (f_jPopupMenu :initform nil)))

(JR.registerInterfaces (quote ProfileActionScriptItem) (quote (ProfileActionScriptItemInterface ActionListener )))

(defvar ProfileActionScriptItem.jcell_EDIT :jnone)
(defun ProfileActionScriptItem.jstatic_EDIT ()
  (when (eq ProfileActionScriptItem.jcell_EDIT :jnone) (setq ProfileActionScriptItem.jcell_EDIT nil) (setq ProfileActionScriptItem.jcell_EDIT "Edit"))
  ProfileActionScriptItem.jcell_EDIT)
(defun ProfileActionScriptItem.jset_EDIT (value) (setq ProfileActionScriptItem.jcell_EDIT value))
(gv-define-simple-setter ProfileActionScriptItem.jstatic_EDIT ProfileActionScriptItem.jset_EDIT)

(defvar ProfileActionScriptItem.jcell_DELETE :jnone)
(defun ProfileActionScriptItem.jstatic_DELETE ()
  (when (eq ProfileActionScriptItem.jcell_DELETE :jnone) (setq ProfileActionScriptItem.jcell_DELETE nil) (setq ProfileActionScriptItem.jcell_DELETE "Delete"))
  ProfileActionScriptItem.jcell_DELETE)
(defun ProfileActionScriptItem.jset_DELETE (value) (setq ProfileActionScriptItem.jcell_DELETE value))
(gv-define-simple-setter ProfileActionScriptItem.jstatic_DELETE ProfileActionScriptItem.jset_DELETE)

(defvar ProfileActionScriptItem.jcell_NEW_CONDITION :jnone)
(defun ProfileActionScriptItem.jstatic_NEW_CONDITION ()
  (when (eq ProfileActionScriptItem.jcell_NEW_CONDITION :jnone) (setq ProfileActionScriptItem.jcell_NEW_CONDITION nil) (setq ProfileActionScriptItem.jcell_NEW_CONDITION "New Condition"))
  ProfileActionScriptItem.jcell_NEW_CONDITION)
(defun ProfileActionScriptItem.jset_NEW_CONDITION (value) (setq ProfileActionScriptItem.jcell_NEW_CONDITION value))
(gv-define-simple-setter ProfileActionScriptItem.jstatic_NEW_CONDITION ProfileActionScriptItem.jset_NEW_CONDITION)

(defvar ProfileActionScriptItem.jcell_NEW_INPUT :jnone)
(defun ProfileActionScriptItem.jstatic_NEW_INPUT ()
  (when (eq ProfileActionScriptItem.jcell_NEW_INPUT :jnone) (setq ProfileActionScriptItem.jcell_NEW_INPUT nil) (setq ProfileActionScriptItem.jcell_NEW_INPUT "New Input"))
  ProfileActionScriptItem.jcell_NEW_INPUT)
(defun ProfileActionScriptItem.jset_NEW_INPUT (value) (setq ProfileActionScriptItem.jcell_NEW_INPUT value))
(gv-define-simple-setter ProfileActionScriptItem.jstatic_NEW_INPUT ProfileActionScriptItem.jset_NEW_INPUT)

(defvar ProfileActionScriptItem.jcell_NEW_OUTPUT :jnone)
(defun ProfileActionScriptItem.jstatic_NEW_OUTPUT ()
  (when (eq ProfileActionScriptItem.jcell_NEW_OUTPUT :jnone) (setq ProfileActionScriptItem.jcell_NEW_OUTPUT nil) (setq ProfileActionScriptItem.jcell_NEW_OUTPUT "New Output"))
  ProfileActionScriptItem.jcell_NEW_OUTPUT)
(defun ProfileActionScriptItem.jset_NEW_OUTPUT (value) (setq ProfileActionScriptItem.jcell_NEW_OUTPUT value))
(gv-define-simple-setter ProfileActionScriptItem.jstatic_NEW_OUTPUT ProfileActionScriptItem.jset_NEW_OUTPUT)

(defvar ProfileActionScriptItem.jcell_NEW_COLOR_AT :jnone)
(defun ProfileActionScriptItem.jstatic_NEW_COLOR_AT ()
  (when (eq ProfileActionScriptItem.jcell_NEW_COLOR_AT :jnone) (setq ProfileActionScriptItem.jcell_NEW_COLOR_AT nil) (setq ProfileActionScriptItem.jcell_NEW_COLOR_AT "Color At"))
  ProfileActionScriptItem.jcell_NEW_COLOR_AT)
(defun ProfileActionScriptItem.jset_NEW_COLOR_AT (value) (setq ProfileActionScriptItem.jcell_NEW_COLOR_AT value))
(gv-define-simple-setter ProfileActionScriptItem.jstatic_NEW_COLOR_AT ProfileActionScriptItem.jset_NEW_COLOR_AT)

(defvar ProfileActionScriptItem.jcell_NEW_TIME_INTERVAL :jnone)
(defun ProfileActionScriptItem.jstatic_NEW_TIME_INTERVAL ()
  (when (eq ProfileActionScriptItem.jcell_NEW_TIME_INTERVAL :jnone) (setq ProfileActionScriptItem.jcell_NEW_TIME_INTERVAL nil) (setq ProfileActionScriptItem.jcell_NEW_TIME_INTERVAL "Time Interval"))
  ProfileActionScriptItem.jcell_NEW_TIME_INTERVAL)
(defun ProfileActionScriptItem.jset_NEW_TIME_INTERVAL (value) (setq ProfileActionScriptItem.jcell_NEW_TIME_INTERVAL value))
(gv-define-simple-setter ProfileActionScriptItem.jstatic_NEW_TIME_INTERVAL ProfileActionScriptItem.jset_NEW_TIME_INTERVAL)

(defvar ProfileActionScriptItem.jcell_NEW_ALWAYS :jnone)
(defun ProfileActionScriptItem.jstatic_NEW_ALWAYS ()
  (when (eq ProfileActionScriptItem.jcell_NEW_ALWAYS :jnone) (setq ProfileActionScriptItem.jcell_NEW_ALWAYS nil) (setq ProfileActionScriptItem.jcell_NEW_ALWAYS "Always On/Off"))
  ProfileActionScriptItem.jcell_NEW_ALWAYS)
(defun ProfileActionScriptItem.jset_NEW_ALWAYS (value) (setq ProfileActionScriptItem.jcell_NEW_ALWAYS value))
(gv-define-simple-setter ProfileActionScriptItem.jstatic_NEW_ALWAYS ProfileActionScriptItem.jset_NEW_ALWAYS)

(defvar ProfileActionScriptItem.jcell_NEW_KEY_INPUT :jnone)
(defun ProfileActionScriptItem.jstatic_NEW_KEY_INPUT ()
  (when (eq ProfileActionScriptItem.jcell_NEW_KEY_INPUT :jnone) (setq ProfileActionScriptItem.jcell_NEW_KEY_INPUT nil) (setq ProfileActionScriptItem.jcell_NEW_KEY_INPUT "Key"))
  ProfileActionScriptItem.jcell_NEW_KEY_INPUT)
(defun ProfileActionScriptItem.jset_NEW_KEY_INPUT (value) (setq ProfileActionScriptItem.jcell_NEW_KEY_INPUT value))
(gv-define-simple-setter ProfileActionScriptItem.jstatic_NEW_KEY_INPUT ProfileActionScriptItem.jset_NEW_KEY_INPUT)

(defvar ProfileActionScriptItem.jcell_NEW_MOUSE_INPUT :jnone)
(defun ProfileActionScriptItem.jstatic_NEW_MOUSE_INPUT ()
  (when (eq ProfileActionScriptItem.jcell_NEW_MOUSE_INPUT :jnone) (setq ProfileActionScriptItem.jcell_NEW_MOUSE_INPUT nil) (setq ProfileActionScriptItem.jcell_NEW_MOUSE_INPUT "Mouse"))
  ProfileActionScriptItem.jcell_NEW_MOUSE_INPUT)
(defun ProfileActionScriptItem.jset_NEW_MOUSE_INPUT (value) (setq ProfileActionScriptItem.jcell_NEW_MOUSE_INPUT value))
(gv-define-simple-setter ProfileActionScriptItem.jstatic_NEW_MOUSE_INPUT ProfileActionScriptItem.jset_NEW_MOUSE_INPUT)

(defvar ProfileActionScriptItem.jcell_NEW_JOYSTICK_INPUT :jnone)
(defun ProfileActionScriptItem.jstatic_NEW_JOYSTICK_INPUT ()
  (when (eq ProfileActionScriptItem.jcell_NEW_JOYSTICK_INPUT :jnone) (setq ProfileActionScriptItem.jcell_NEW_JOYSTICK_INPUT nil) (setq ProfileActionScriptItem.jcell_NEW_JOYSTICK_INPUT "Joystick"))
  ProfileActionScriptItem.jcell_NEW_JOYSTICK_INPUT)
(defun ProfileActionScriptItem.jset_NEW_JOYSTICK_INPUT (value) (setq ProfileActionScriptItem.jcell_NEW_JOYSTICK_INPUT value))
(gv-define-simple-setter ProfileActionScriptItem.jstatic_NEW_JOYSTICK_INPUT ProfileActionScriptItem.jset_NEW_JOYSTICK_INPUT)

(defvar ProfileActionScriptItem.jcell_NEW_IMAGE_OUTPUT :jnone)
(defun ProfileActionScriptItem.jstatic_NEW_IMAGE_OUTPUT ()
  (when (eq ProfileActionScriptItem.jcell_NEW_IMAGE_OUTPUT :jnone) (setq ProfileActionScriptItem.jcell_NEW_IMAGE_OUTPUT nil) (setq ProfileActionScriptItem.jcell_NEW_IMAGE_OUTPUT "Image"))
  ProfileActionScriptItem.jcell_NEW_IMAGE_OUTPUT)
(defun ProfileActionScriptItem.jset_NEW_IMAGE_OUTPUT (value) (setq ProfileActionScriptItem.jcell_NEW_IMAGE_OUTPUT value))
(gv-define-simple-setter ProfileActionScriptItem.jstatic_NEW_IMAGE_OUTPUT ProfileActionScriptItem.jset_NEW_IMAGE_OUTPUT)

    
(defun ProfileActionScriptItem.jnew_2 (l_label l_node)
  (let ((this (make-instance 'ProfileActionScriptItem)))
    (ProfileActionScriptItem.jinit_2 this l_label l_node)
    this))

(defun ProfileActionScriptItem.jinit_2 (this l_label l_node)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "DefaultMutableTreeNode" 1 this l_label)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
     nil)
        (jm_init_0 this)
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "Label: " l_label) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR))))
  this)

    
(defun ProfileActionScriptItem.jnew_1 (l_label)
  (let ((this (make-instance 'ProfileActionScriptItem)))
    (ProfileActionScriptItem.jinit_1 this l_label)
    this))

(defun ProfileActionScriptItem.jinit_1 (this l_label)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "DefaultMutableTreeNode" 1 this l_label)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
     nil)
        (jm_init_0 this)
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "Label: " l_label) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR))))
  this)

    
(unless (fboundp 'jm_init_0) (cl-defgeneric jm_init_0 (this)))
(cl-defmethod jm_init_0 ((this ProfileActionScriptItem))
  (let (l_jMenuItemEdit l_jMenuItemDelete)
    (cl-block jreturn
        (jm_setJPopupMenu_1 this (JPopupMenu.jnew_0))
        (setf l_jMenuItemEdit (JMenuItem.jnew_1 (ProfileActionScriptItem.jstatic_EDIT)))
        (setf l_jMenuItemDelete (JMenuItem.jnew_1 (ProfileActionScriptItem.jstatic_DELETE)))
        (jm_addActionListener_1 l_jMenuItemEdit this)
        (jm_addActionListener_1 l_jMenuItemDelete this)
        (jm_add_1 (jm_getJPopupMenu_0 this) l_jMenuItemEdit)
        (jm_add_1 (jm_getJPopupMenu_0 this) l_jMenuItemDelete))))

    
(unless (fboundp 'jm_process_1) (cl-defgeneric jm_process_1 (this p1)))
(cl-defmethod jm_process_1 ((this ProfileActionScriptItem) l_frame)
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_getJPopupMenu_0) (cl-defgeneric jm_getJPopupMenu_0 (this)))
(cl-defmethod jm_getJPopupMenu_0 ((this ProfileActionScriptItem))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_jPopupMenu)))))

    
(unless (fboundp 'jm_showDialog_0) (cl-defgeneric jm_showDialog_0 (this)))
(cl-defmethod jm_showDialog_0 ((this ProfileActionScriptItem))
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_actionPerformed_1) (cl-defgeneric jm_actionPerformed_1 (this p1)))
(cl-defmethod jm_actionPerformed_1 ((this ProfileActionScriptItem) l_actionEvent)
  (let ()
    (cl-block jreturn
        (if (= (jm_compareTo_1 (jm_getActionCommand_0 l_actionEvent) (ProfileActionScriptItem.jstatic_EDIT)) 0)
            (progn
            (jm_showDialog_0 this))))))

    
(unless (fboundp 'jm_setJPopupMenu_1) (cl-defgeneric jm_setJPopupMenu_1 (this p1)))
(cl-defmethod jm_setJPopupMenu_1 ((this ProfileActionScriptItem) l_jPopupMenu)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_jPopupMenu) l_jPopupMenu))))
(JR.inheritStatics "ProfileActionScriptItem" "DefaultMutableTreeNode")
(JR.inheritStatics "ProfileActionScriptItem" "ProfileActionScriptItemInterface")
(JR.inheritStatics "ProfileActionScriptItem" "ActionListener")


(JR.classPackage "ProfileActionScriptItem" "org.allbinary.input.automation.actions.script")

