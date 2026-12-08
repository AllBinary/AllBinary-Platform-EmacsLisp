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
;;;; package org.allbinary.emulator.device

(defclass TrueTypeFontUtil (TrueTypeFontUtilBase)
  ((f_fontImage :initform nil)))

(defvar TrueTypeFontUtil.jcell_instance :jnone)
(defun TrueTypeFontUtil.jstatic_instance ()
  (when (eq TrueTypeFontUtil.jcell_instance :jnone) (setq TrueTypeFontUtil.jcell_instance nil) (setq TrueTypeFontUtil.jcell_instance (TrueTypeFontUtil.jnew_0)))
  TrueTypeFontUtil.jcell_instance)
(defun TrueTypeFontUtil.jset_instance (value) (setq TrueTypeFontUtil.jcell_instance value))
(gv-define-simple-setter TrueTypeFontUtil.jstatic_instance TrueTypeFontUtil.jset_instance)

    
(defun TrueTypeFontUtil.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (TrueTypeFontUtil.jstatic_instance)))))

    
(defun TrueTypeFontUtil.jnew_0 ()
  (let ((this (make-instance 'TrueTypeFontUtil)))
    (TrueTypeFontUtil.jinit_0 this)
    this))

(defun TrueTypeFontUtil.jinit_0 (this)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "TrueTypeFontUtilBase" 1 this 1)
    (setf (slot-value this 'f_fontImage) (OpenGLESImage.jstatic_NULL_OPENGL_IMAGE)) nil)))
  this)

    
(unless (fboundp 'jm_getAsTextureSize_1) (cl-defgeneric jm_getAsTextureSize_1 (this p1)))
(cl-defmethod jm_getAsTextureSize_1 ((this TrueTypeFontUtil) l_textureSize)
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_getCellSize_1) (cl-defgeneric jm_getCellSize_1 (this p1)))
(cl-defmethod jm_getCellSize_1 ((this TrueTypeFontUtil) l_cellSize)
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_getFontBitmap_4) (cl-defgeneric jm_getFontBitmap_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_getFontBitmap_4 ((this TrueTypeFontUtil) l_filename l_fontSize l_cellSize l_basicColor)
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_saveFontAtlasAsFile_0) (cl-defgeneric jm_saveFontAtlasAsFile_0 (this)))
(cl-defmethod jm_saveFontAtlasAsFile_0 ((this TrueTypeFontUtil))
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_getFontBitmapGL_4) (cl-defgeneric jm_getFontBitmapGL_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_getFontBitmapGL_4 ((this TrueTypeFontUtil) l_gl l_filename l_cellSize l_basicColor)
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_getFontWidths_2) (cl-defgeneric jm_getFontWidths_2 (this p1 p2)))
(cl-defmethod jm_getFontWidths_2 ((this TrueTypeFontUtil) l_filename l_fontSize)
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))
(JR.inheritStatics "TrueTypeFontUtil" "TrueTypeFontUtilBase")


(JR.classPackage "TrueTypeFontUtil" "org.allbinary.emulator.device")

