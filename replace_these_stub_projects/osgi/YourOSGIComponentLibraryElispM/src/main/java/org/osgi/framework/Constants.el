;;; -*- lexical-binding: t; -*-
;;;; Generated Code Do Not Modify
;;;; package org.osgi.framework

(defclass Constants (JObject)
  ())

(defvar Constants.jcell_BUNDLE_SYMBOLICNAME :jnone)
(defun Constants.jstatic_BUNDLE_SYMBOLICNAME ()
  (when (eq Constants.jcell_BUNDLE_SYMBOLICNAME :jnone) (setq Constants.jcell_BUNDLE_SYMBOLICNAME nil) (setq Constants.jcell_BUNDLE_SYMBOLICNAME (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING)))
  Constants.jcell_BUNDLE_SYMBOLICNAME)
(defun Constants.jset_BUNDLE_SYMBOLICNAME (value) (setq Constants.jcell_BUNDLE_SYMBOLICNAME value))
(gv-define-simple-setter Constants.jstatic_BUNDLE_SYMBOLICNAME Constants.jset_BUNDLE_SYMBOLICNAME)

(defun Constants.jnew_0 ()
  (let ((this (make-instance 'Constants)))
    (Constants.jinit_0 this)
    this))

(defun Constants.jinit_0 (this)
  this)


(JR.classPackage "Constants" "org.osgi.framework")

