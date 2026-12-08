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
;;;; package org.allbinary.logic.communication.http.request

(defclass HttpRequestUtil (JObject)
  ())

(defvar HttpRequestUtil.jcell_instance :jnone)
(defun HttpRequestUtil.jstatic_instance ()
  (when (eq HttpRequestUtil.jcell_instance :jnone) (setq HttpRequestUtil.jcell_instance nil) (setq HttpRequestUtil.jcell_instance (HttpRequestUtil.jnew_0)))
  HttpRequestUtil.jcell_instance)
(defun HttpRequestUtil.jset_instance (value) (setq HttpRequestUtil.jcell_instance value))
(gv-define-simple-setter HttpRequestUtil.jstatic_instance HttpRequestUtil.jset_instance)

    
(defun HttpRequestUtil.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (HttpRequestUtil.jstatic_instance)))))

    
(defun HttpRequestUtil.jnew_0 ()
  (let ((this (make-instance 'HttpRequestUtil)))
    (HttpRequestUtil.jinit_0 this)
    this))

(defun HttpRequestUtil.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_getLastSeparatorIndex_1) (cl-defgeneric jm_getLastSeparatorIndex_1 (this p1)))
(cl-defmethod jm_getLastSeparatorIndex_1 ((this HttpRequestUtil) l_requestPath)
  (let (l_beginIndex)
    (cl-block jreturn
        (setf l_beginIndex (JR.lastIndexOf l_requestPath (slot-value (AbPathData.jm_getInstance_0) 'f_SEPARATOR)))
        (if (< l_beginIndex 0)
            (progn
            (setf l_beginIndex (JR.lastIndexOf l_requestPath (JR.unescape "\\\\")))))
        (cl-return-from jreturn l_beginIndex))))

    
(unless (fboundp 'jm_generateFileName_1) (cl-defgeneric jm_generateFileName_1 (this p1)))
(cl-defmethod jm_generateFileName_1 ((this HttpRequestUtil) l_requestPath)
  (let (l_beginIndex)
    (cl-block jreturn
        (setf l_beginIndex (jm_getLastSeparatorIndex_1 this l_requestPath))
        (if (< l_beginIndex 0)
            (progn
            (cl-return-from jreturn l_requestPath))
            (progn
            (cl-return-from jreturn (JR.substring l_requestPath (JR.i32 (+ l_beginIndex 1)))))))))


(JR.classPackage "HttpRequestUtil" "org.allbinary.logic.communication.http.request")

