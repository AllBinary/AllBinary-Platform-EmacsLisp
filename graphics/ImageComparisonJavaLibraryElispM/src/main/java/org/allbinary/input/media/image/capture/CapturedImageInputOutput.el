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
;;;; package org.allbinary.input.media.image.capture

(defclass CapturedImageInputOutput (JObject)
  ((f_logUtil :initform nil)))

(JR.registerInterfaces (quote CapturedImageInputOutput) (quote (ImageIOInterface )))

(defun CapturedImageInputOutput.jnew_0 ()
  (let ((this (make-instance 'CapturedImageInputOutput)))
    (CapturedImageInputOutput.jinit_0 this)
    this))

(defun CapturedImageInputOutput.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
  this)

    
(unless (fboundp 'jm_save_1) (cl-defgeneric jm_save_1 (this p1)))
(cl-defmethod jm_save_1 ((this CapturedImageInputOutput) l_frame)
  (let (l_commonStrings l_capturedBufferedImageCacheable)
    (cl-block jreturn
        (setf l_commonStrings (CommonStrings.jm_getInstance_0))
        (setf l_capturedBufferedImageCacheable (jm_get_1 (CapturedBufferedImagesCacheSingleton.jm_getInstance_0) l_frame))
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "Saving: " (jm_toString_0 l_capturedBufferedImageCacheable)) this (slot-value l_commonStrings 'f_SAVE))
        (jm_save_2 this (jm_getBufferedImage_0 l_capturedBufferedImageCacheable) l_frame))))

    
(unless (fboundp 'jm_save_2) (cl-defgeneric jm_save_2 (this p1 p2)))
(cl-defmethod jm_save_2 ((this CapturedImageInputOutput) l_bufferedImage l_frame)
  (let (l_commonStrings l_imageUtil l_filePathStringBuffer l_filePath l_imagePersistanceUtil)
    (cl-block jreturn
        (setf l_commonStrings (CommonStrings.jm_getInstance_0))
        (setf l_imageUtil (ImageUtil.jm_getInstance_0))
        (setf l_filePathStringBuffer (StringMaker.jnew_0))
        (jm_append_1 l_filePathStringBuffer (ImageOutputData.jstatic_SAVE_PATH))
        (jm_append_1 l_filePathStringBuffer (LongUtil.jm_fillIn_1 (jm_toString_0 l_frame)))
        (jm_append_1 l_filePathStringBuffer (jm_getExtension_0 (slot-value (MediaDataFactory.jm_getInstance_0) 'f_JPG)))
        (setf l_filePath (jm_toString_0 l_filePathStringBuffer))
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat (JR.concat "Image File Path: " l_filePath) (jm_toString_1 l_imageUtil l_bufferedImage)) this (slot-value l_commonStrings 'f_SAVE))
        (setf l_imagePersistanceUtil (ImagePersistanceUtil.jm_getInstance_0))
        (jm_saveWithImageIO_2 l_imagePersistanceUtil l_filePath l_bufferedImage))))
(JR.inheritStatics "CapturedImageInputOutput" "ImageIOInterface")


(JR.classPackage "CapturedImageInputOutput" "org.allbinary.input.media.image.capture")

