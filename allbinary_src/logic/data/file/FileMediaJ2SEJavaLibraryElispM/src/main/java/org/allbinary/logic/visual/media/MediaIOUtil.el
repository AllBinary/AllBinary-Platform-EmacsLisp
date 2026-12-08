;;; -*- lexical-binding: t; -*-
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.logic.visual.media

(defclass MediaIOUtil (JObject)
  ())

(defvar MediaIOUtil.jcell_instance :jnone)
(defun MediaIOUtil.jstatic_instance ()
  (when (eq MediaIOUtil.jcell_instance :jnone) (setq MediaIOUtil.jcell_instance nil) (setq MediaIOUtil.jcell_instance (MediaIOUtil.jnew_0)))
  MediaIOUtil.jcell_instance)
(defun MediaIOUtil.jset_instance (value) (setq MediaIOUtil.jcell_instance value))
(gv-define-simple-setter MediaIOUtil.jstatic_instance MediaIOUtil.jset_instance)

(defun MediaIOUtil.jnew_0 ()
  (let ((this (make-instance 'MediaIOUtil)))
    (MediaIOUtil.jinit_0 this)
    this))

(defun MediaIOUtil.jinit_0 (this)
  this)

    
(defun MediaIOUtil.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (MediaIOUtil.jstatic_instance)))))

    
(unless (fboundp 'jm_getReaderFormatNames_0) (cl-defgeneric jm_getReaderFormatNames_0 (this)))
(cl-defmethod jm_getReaderFormatNames_0 ((this MediaIOUtil))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (ImageIO.jm_getReaderFormatNames_0)))))

    
(unless (fboundp 'jm_getWriterFormatNames_0) (cl-defgeneric jm_getWriterFormatNames_0 (this)))
(cl-defmethod jm_getWriterFormatNames_0 ((this MediaIOUtil))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (ImageIO.jm_getWriterFormatNames_0)))))


(JR.classPackage "MediaIOUtil" "org.allbinary.logic.visual.media")

