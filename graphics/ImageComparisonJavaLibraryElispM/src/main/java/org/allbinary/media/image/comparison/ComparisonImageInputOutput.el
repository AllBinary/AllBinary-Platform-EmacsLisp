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
;;;; package org.allbinary.media.image.comparison

(defclass ComparisonImageInputOutput (JObject)
  ((f_logUtil :initform nil)))

(JR.registerInterfaces (quote ComparisonImageInputOutput) (quote (ImageIOInterface )))

(defvar ComparisonImageInputOutput.jcell_ROOT_NAME :jnone)
(defun ComparisonImageInputOutput.jstatic_ROOT_NAME ()
  (when (eq ComparisonImageInputOutput.jcell_ROOT_NAME :jnone) (setq ComparisonImageInputOutput.jcell_ROOT_NAME nil) (setq ComparisonImageInputOutput.jcell_ROOT_NAME "_Changed_"))
  ComparisonImageInputOutput.jcell_ROOT_NAME)
(defun ComparisonImageInputOutput.jset_ROOT_NAME (value) (setq ComparisonImageInputOutput.jcell_ROOT_NAME value))
(gv-define-simple-setter ComparisonImageInputOutput.jstatic_ROOT_NAME ComparisonImageInputOutput.jset_ROOT_NAME)

    
(defun ComparisonImageInputOutput.jnew_0 ()
  (let ((this (make-instance 'ComparisonImageInputOutput)))
    (ComparisonImageInputOutput.jinit_0 this)
    this))

(defun ComparisonImageInputOutput.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_save_1) (cl-defgeneric jm_save_1 (this p1)))
(cl-defmethod jm_save_1 ((this ComparisonImageInputOutput) l_frame)
  (let (l_commonStrings l_imageComparisonResultFrameCacheable l_imageComparisonResult)
    (cl-block jreturn
        (setf l_commonStrings (CommonStrings.jm_getInstance_0))
        (if (> l_frame 0)
            (progn
            (setf l_imageComparisonResultFrameCacheable (jm_get_1 (ImageComparisonResultCacheSingleton.jm_getInstance_0) l_frame))
            (if (not (null l_imageComparisonResultFrameCacheable))
                (progn
                (setf l_imageComparisonResult (jm_getImageComparisonResult_0 l_imageComparisonResultFrameCacheable))
                (jm_save_2 this l_imageComparisonResult (jm_getFrame_0 l_imageComparisonResultFrameCacheable)))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "Comparison Results Not Available for Output: " (JR.str l_frame)) this (slot-value l_commonStrings 'f_SAVE)))))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "No Comparison Results: for first frame: " (JR.str l_frame)) this (slot-value l_commonStrings 'f_SAVE)))))))

    
(unless (fboundp 'jm_save_2) (cl-defgeneric jm_save_2 (this p1 p2)))
(cl-defmethod jm_save_2 ((this ComparisonImageInputOutput) l_imageComparisonResult l_frame)
  (let (l_commonStrings l_filePathStringBuffer l_filePathStringBuffer1 l_filePath1 l_filePathStringBuffer2 l_filePath2 l_bufferedImageCacheables l_bufferedImageArray l_imagePersistanceUtil)
    (cl-block jreturn
        (setf l_commonStrings (CommonStrings.jm_getInstance_0))
        (setf l_filePathStringBuffer (StringMaker.jnew_0))
        (jm_append_1 l_filePathStringBuffer (ImageOutputData.jstatic_SAVE_PATH))
        (jm_append_1 l_filePathStringBuffer (LongUtil.jm_fillIn_1 (jm_toString_0 l_frame)))
        (jm_append_1 l_filePathStringBuffer (ComparisonImageInputOutput.jstatic_ROOT_NAME))
        (setf l_filePathStringBuffer1 (StringMaker.jnew_0))
        (jm_append_1 l_filePathStringBuffer1 (jm_toString_0 l_filePathStringBuffer))
        (jm_append_1 l_filePathStringBuffer1 "_1")
        (jm_append_1 l_filePathStringBuffer1 (jm_getExtension_0 (slot-value (MediaDataFactory.jm_getInstance_0) 'f_JPG)))
        (setf l_filePath1 (jm_toString_0 l_filePathStringBuffer1))
        (setf l_filePathStringBuffer2 (StringMaker.jnew_0))
        (jm_append_1 l_filePathStringBuffer2 (jm_toString_0 l_filePathStringBuffer))
        (jm_append_1 l_filePathStringBuffer2 "_2")
        (jm_append_1 l_filePathStringBuffer2 (jm_getExtension_0 (slot-value (MediaDataFactory.jm_getInstance_0) 'f_JPG)))
        (setf l_filePath2 (jm_toString_0 l_filePathStringBuffer2))
        (setf l_bufferedImageCacheables (ChangedPixelsUtil.jm_generateBufferedImageChacheables_1 l_imageComparisonResult))
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "Comparison Image File Path 1: " l_filePath1) this (slot-value l_commonStrings 'f_SAVE))
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "Comparison Image File Path 2: " l_filePath2) this (slot-value l_commonStrings 'f_SAVE))
        (setf l_bufferedImageArray (JR.newArray nil 2))
        (setf (aref l_bufferedImageArray 0) (jm_getBufferedImage_0 (aref l_bufferedImageCacheables 0)))
        (setf (aref l_bufferedImageArray 1) (jm_getBufferedImage_0 (aref l_bufferedImageCacheables 1)))
        (setf l_imagePersistanceUtil (ImagePersistanceUtil.jm_getInstance_0))
        (jm_saveWithImageIO_2 l_imagePersistanceUtil l_filePath1 (aref l_bufferedImageArray 0))
        (jm_saveWithImageIO_2 l_imagePersistanceUtil l_filePath2 (aref l_bufferedImageArray 1)))))
(JR.inheritStatics "ComparisonImageInputOutput" "ImageIOInterface")


(JR.classPackage "ComparisonImageInputOutput" "org.allbinary.media.image.comparison")

