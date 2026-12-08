;;; -*- lexical-binding: t; -*-
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.graphics.font

;OpenGLNoneOther2JavaLibrary
(defclass FontDebugBase (JObject)
  ((f_SET_FONT :initform nil)))

(defvar FontDebugBase.jcell_instanceBase :jnone)
(defun FontDebugBase.jstatic_instanceBase ()
  (when (eq FontDebugBase.jcell_instanceBase :jnone) (setq FontDebugBase.jcell_instanceBase nil) (setq FontDebugBase.jcell_instanceBase (FontDebugBase.jnew_0)))
  FontDebugBase.jcell_instanceBase)
(defun FontDebugBase.jset_instanceBase (value) (setq FontDebugBase.jcell_instanceBase value))
(gv-define-simple-setter FontDebugBase.jstatic_instanceBase FontDebugBase.jset_instanceBase)

(defun FontDebugBase.jnew_0 ()
  (let ((this (make-instance 'FontDebugBase)))
    (FontDebugBase.jinit_0 this)
    this))

(defun FontDebugBase.jinit_0 (this)
    (setf (slot-value this 'f_SET_FONT) "setFont")
  this)

    
(defun FontDebugBase.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (FontDebugBase.jstatic_instanceBase)))))

    
(unless (fboundp 'jm_debugMetrics_4) (cl-defgeneric jm_debugMetrics_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_debugMetrics_4 ((this FontDebugBase) l_currentFont l_convertedTextSize l_displayMetrics l_stringBuffer)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_debugDpi_2) (cl-defgeneric jm_debugDpi_2 (this p1 p2)))
(cl-defmethod jm_debugDpi_2 ((this FontDebugBase) l_densityDpi l_stringBuffer)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_debugDimension_4) (cl-defgeneric jm_debugDimension_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_debugDimension_4 ((this FontDebugBase) l_currentFont l_convertedTextSize l_longestDimensionTotalPixels l_stringBuffer)
  (let ()
    (cl-block jreturn nil)))


(JR.classPackage "FontDebugBase" "org.allbinary.graphics.font")

