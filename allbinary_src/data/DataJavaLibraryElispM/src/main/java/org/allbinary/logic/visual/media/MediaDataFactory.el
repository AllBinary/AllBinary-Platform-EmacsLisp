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
;;;; package org.allbinary.logic.visual.media

(defclass MediaDataFactory (JObject)
  ((f_AVI :initform nil)
   (f_BMP :initform nil)
   (f_CEL :initform nil)
   (f_FITS :initform nil)
   (f_FLI :initform nil)
   (f_GBR :initform nil)
   (f_GIF :initform nil)
   (f_GIH :initform nil)
   (f_JPG :initform nil)
   (f_PIX :initform nil)
   (f_PNG :initform nil)
   (f_PNM :initform nil)
   (f_PSD :initform nil)
   (f_PSP :initform nil)
   (f_PS :initform nil)
   (f_SGI :initform nil)
   (f_SWF :initform nil)
   (f_TGA :initform nil)
   (f_TIFF :initform nil)
   (f_WMF :initform nil)))

(defvar MediaDataFactory.jcell_instance :jnone)
(defun MediaDataFactory.jstatic_instance ()
  (when (eq MediaDataFactory.jcell_instance :jnone) (setq MediaDataFactory.jcell_instance nil) (setq MediaDataFactory.jcell_instance (MediaDataFactory.jnew_0)))
  MediaDataFactory.jcell_instance)
(defun MediaDataFactory.jset_instance (value) (setq MediaDataFactory.jcell_instance value))
(gv-define-simple-setter MediaDataFactory.jstatic_instance MediaDataFactory.jset_instance)

(defun MediaDataFactory.jnew_0 ()
  (let ((this (make-instance 'MediaDataFactory)))
    (MediaDataFactory.jinit_0 this)
    this))

(defun MediaDataFactory.jinit_0 (this)
    (setf (slot-value this 'f_AVI) (MediaData.jnew_1 "avi"))
    (setf (slot-value this 'f_BMP) (MediaData.jnew_1 "bmp"))
    (setf (slot-value this 'f_CEL) (MediaData.jnew_1 "cel"))
    (setf (slot-value this 'f_FITS) (MediaData.jnew_1 "fits"))
    (setf (slot-value this 'f_FLI) (MediaData.jnew_1 "fli"))
    (setf (slot-value this 'f_GBR) (MediaData.jnew_1 "gbr"))
    (setf (slot-value this 'f_GIF) (MediaData.jnew_1 "gif"))
    (setf (slot-value this 'f_GIH) (MediaData.jnew_1 "gih"))
    (setf (slot-value this 'f_JPG) (MediaData.jnew_1 "jpg"))
    (setf (slot-value this 'f_PIX) (MediaData.jnew_1 "pix"))
    (setf (slot-value this 'f_PNG) (MediaData.jnew_1 "png"))
    (setf (slot-value this 'f_PNM) (MediaData.jnew_1 "pnm"))
    (setf (slot-value this 'f_PSD) (MediaData.jnew_1 "psd"))
    (setf (slot-value this 'f_PSP) (MediaData.jnew_1 "psp"))
    (setf (slot-value this 'f_PS) (MediaData.jnew_1 "ps"))
    (setf (slot-value this 'f_SGI) (MediaData.jnew_1 "SGI"))
    (setf (slot-value this 'f_SWF) (MediaData.jnew_1 "swf"))
    (setf (slot-value this 'f_TGA) (MediaData.jnew_1 "tga"))
    (setf (slot-value this 'f_TIFF) (MediaData.jnew_1 "tiff"))
    (setf (slot-value this 'f_WMF) (MediaData.jnew_1 "wmf"))
  this)

    
(defun MediaDataFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (MediaDataFactory.jstatic_instance)))))


(JR.classPackage "MediaDataFactory" "org.allbinary.logic.visual.media")

