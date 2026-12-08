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
;;;; package org.allbinary.logic.visual.transform.template.customizer.widgets.logo

(defclass LogoImageFileUtil (JObject)
  ((f_directory :initform nil)
   (f_fileName :initform nil)
   (f_imageFileAbPath :initform nil)))

    
(defun LogoImageFileUtil.jnew_2 (l_imageAbPath l_imageFile)
  (let ((this (make-instance 'LogoImageFileUtil)))
    (LogoImageFileUtil.jinit_2 this l_imageAbPath l_imageFile)
    this))

(defun LogoImageFileUtil.jinit_2 (this l_imageAbPath l_imageFile)
    (setf (slot-value this 'f_directory) (Directory.jm_getInstance_0))
    
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_fileName) l_imageFile)
        (setf (JR.lexicalField this 'f_imageFileAbPath) l_imageAbPath)))
  this)

    
(unless (fboundp 'jm_saveFiles_1) (cl-defgeneric jm_saveFiles_1 (this p1)))
(cl-defmethod jm_saveFiles_1 ((this LogoImageFileUtil) l_fileItem)
  (let (l_originalImageFile)
    (cl-block jreturn
        (if (null (JR.lexicalField this 'f_fileName))
            (progn
            (JR.throw (JR.newException "Exception" "Image File Name Was Null"))))
        (if (not (jm_create_1 (JR.lexicalField this 'f_directory) (JR.lexicalField this 'f_imageFileAbPath)))
            (progn
            (JR.throw (JR.newException "Exception" "Unable to save file to non creatable directory"))))
        (setf l_originalImageFile (AbFile.jm_createAbFile_1 (JR.concat (jm_toString_0 (JR.lexicalField this 'f_imageFileAbPath)) (JR.lexicalField this 'f_fileName))))
        (jm_createNewFile_0 l_originalImageFile)
        (jm_write_2 (FileUtil.jm_getInstance_0) (ByteArrayInputStream.jnew_1 (jm_get_0 l_fileItem)) l_originalImageFile))))


(JR.classPackage "LogoImageFileUtil" "org.allbinary.logic.visual.transform.template.customizer.widgets.logo")

