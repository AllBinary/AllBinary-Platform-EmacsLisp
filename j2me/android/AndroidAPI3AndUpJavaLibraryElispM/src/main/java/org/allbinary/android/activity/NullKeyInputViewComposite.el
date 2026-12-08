;;; -*- lexical-binding: t; -*-
;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2025 AllBinary 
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
;;;; package org.allbinary.android.activity

(defclass NullKeyInputViewComposite (JObject)
  ())

(JR.registerInterfaces (quote NullKeyInputViewComposite) (quote (KeyInputViewCompositeInterface )))

(defvar NullKeyInputViewComposite.jcell_NULL_KEY_INPUT_VIEW_COMPOSITE :jnone)
(defun NullKeyInputViewComposite.jstatic_NULL_KEY_INPUT_VIEW_COMPOSITE ()
  (when (eq NullKeyInputViewComposite.jcell_NULL_KEY_INPUT_VIEW_COMPOSITE :jnone) (setq NullKeyInputViewComposite.jcell_NULL_KEY_INPUT_VIEW_COMPOSITE nil) (setq NullKeyInputViewComposite.jcell_NULL_KEY_INPUT_VIEW_COMPOSITE (NullKeyInputViewComposite.jnew_0)))
  NullKeyInputViewComposite.jcell_NULL_KEY_INPUT_VIEW_COMPOSITE)
(defun NullKeyInputViewComposite.jset_NULL_KEY_INPUT_VIEW_COMPOSITE (value) (setq NullKeyInputViewComposite.jcell_NULL_KEY_INPUT_VIEW_COMPOSITE value))
(gv-define-simple-setter NullKeyInputViewComposite.jstatic_NULL_KEY_INPUT_VIEW_COMPOSITE NullKeyInputViewComposite.jset_NULL_KEY_INPUT_VIEW_COMPOSITE)

(defun NullKeyInputViewComposite.jnew_0 ()
  (let ((this (make-instance 'NullKeyInputViewComposite)))
    (NullKeyInputViewComposite.jinit_0 this)
    this))

(defun NullKeyInputViewComposite.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_setKeyInputView_1) (cl-defgeneric jm_setKeyInputView_1 (this p1)))
(cl-defmethod jm_setKeyInputView_1 ((this NullKeyInputViewComposite) l_keyInputView)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_getRootView_0) (cl-defgeneric jm_getRootView_0 (this)))
(cl-defmethod jm_getRootView_0 ((this NullKeyInputViewComposite))
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_getView_0) (cl-defgeneric jm_getView_0 (this)))
(cl-defmethod jm_getView_0 ((this NullKeyInputViewComposite))
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_runOnUiThread_1) (cl-defgeneric jm_runOnUiThread_1 (this p1)))
(cl-defmethod jm_runOnUiThread_1 ((this NullKeyInputViewComposite) l_action)
  (let ()
    (cl-block jreturn nil)))
(JR.inheritStatics "NullKeyInputViewComposite" "KeyInputViewCompositeInterface")


(JR.classPackage "NullKeyInputViewComposite" "org.allbinary.android.activity")

