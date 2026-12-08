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
;;;; package org.allbinary.logic.communication.http.file.upload.media

(defclass UploadMediaSingleton (JObject)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)
   (f_readerFileTypesHashMap :initform nil)
   (f_writerFileTypesHashMap :initform nil)))

(defvar UploadMediaSingleton.jcell_uploadMedia :jnone)
(defun UploadMediaSingleton.jstatic_uploadMedia ()
  (when (eq UploadMediaSingleton.jcell_uploadMedia :jnone) (setq UploadMediaSingleton.jcell_uploadMedia nil) (setq UploadMediaSingleton.jcell_uploadMedia nil))
  UploadMediaSingleton.jcell_uploadMedia)
(defun UploadMediaSingleton.jset_uploadMedia (value) (setq UploadMediaSingleton.jcell_uploadMedia value))
(gv-define-simple-setter UploadMediaSingleton.jstatic_uploadMedia UploadMediaSingleton.jset_uploadMedia)

    
(defun UploadMediaSingleton.jnew_0 ()
  (let ((this (make-instance 'UploadMediaSingleton)))
    (UploadMediaSingleton.jinit_0 this)
    this))

(defun UploadMediaSingleton.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    
    
  (let (l_hashMap l_set l_mediaDataNameArray l_size l_mediaDataName l_mediaData l_index l_mediaIOUtil l_RESIZABLE_MEDIA l_readerFileTypes l_writerFileTypes l_stringBuffer)
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_readerFileTypesHashMap) (jm_createHashMap_0 (StdUtil.jm_getInstance_0)))
        (setf (JR.lexicalField this 'f_writerFileTypesHashMap) (jm_createHashMap_0 (StdUtil.jm_getInstance_0)))
        (setf l_hashMap (MediaData.jm_toHashMap_0))
        (setf l_set (jm_keySet_0 l_hashMap))
        (setf l_mediaDataNameArray (jm_toArray_0 l_set))
        (setf l_size (length l_mediaDataNameArray))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_mediaDataName (aref l_mediaDataNameArray l_index))
            (setf l_mediaData (jm_get_1 l_hashMap l_mediaDataName))
            (jm_put_2 (JR.lexicalField this 'f_readerFileTypesHashMap) (jm_getName_0 l_mediaData) (jm_getType_0 l_mediaData)))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (setf l_mediaIOUtil (MediaIOUtil.jm_getInstance_0))
        (setf l_RESIZABLE_MEDIA (slot-value (MediaTypeData.jm_getInstance_0) 'f_RESIZABLE_MEDIA))
        (setf l_readerFileTypes (jm_getReaderFormatNames_0 l_mediaIOUtil))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index (length l_readerFileTypes))
                (cl-block jcontinue
            (jm_put_2 (JR.lexicalField this 'f_readerFileTypesHashMap) (aref l_readerFileTypes l_index) l_RESIZABLE_MEDIA))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (setf l_writerFileTypes (jm_getWriterFormatNames_0 l_mediaIOUtil))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index (length l_writerFileTypes))
                (cl-block jcontinue
            (jm_put_2 (JR.lexicalField this 'f_writerFileTypesHashMap) (aref l_writerFileTypes l_index) l_RESIZABLE_MEDIA))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_HTTPREQUEST))
            (progn
            (setf l_stringBuffer (StringMaker.jnew_0))
            (jm_append_1 l_stringBuffer "Supported Media Readers: ")
            (jm_append_1 l_stringBuffer (jm_toString_0 (JR.lexicalField this 'f_readerFileTypesHashMap)))
            (jm_append_1 l_stringBuffer " Writers: ")
            (jm_append_1 l_stringBuffer (jm_toString_0 (JR.lexicalField this 'f_writerFileTypesHashMap)))
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 l_stringBuffer) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR))))))
  this)

    
(defun UploadMediaSingleton.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (if (null (UploadMediaSingleton.jstatic_uploadMedia))
            (progn
            (setf (UploadMediaSingleton.jstatic_uploadMedia) (UploadMediaSingleton.jnew_0))))
        (cl-return-from jreturn (UploadMediaSingleton.jstatic_uploadMedia)))))

    
(unless (fboundp 'jm_isReaderSupported_1) (cl-defgeneric jm_isReaderSupported_1 (this p1)))
(cl-defmethod jm_isReaderSupported_1 ((this UploadMediaSingleton) l_mediaFileType)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_containsKey_1 (JR.lexicalField this 'f_readerFileTypesHashMap) l_mediaFileType)))))

    
(unless (fboundp 'jm_isWriterSupported_1) (cl-defgeneric jm_isWriterSupported_1 (this p1)))
(cl-defmethod jm_isWriterSupported_1 ((this UploadMediaSingleton) l_mediaFileType)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_containsKey_1 (JR.lexicalField this 'f_readerFileTypesHashMap) l_mediaFileType)))))

    
(unless (fboundp 'jm_isSupported_1) (cl-defgeneric jm_isSupported_1 (this p1)))
(cl-defmethod jm_isSupported_1 ((this UploadMediaSingleton) l_mediaFileType)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (and (jm_isReaderSupported_1 this l_mediaFileType) (jm_isWriterSupported_1 this l_mediaFileType))))))

    
(unless (fboundp 'jm_isMedia_2) (cl-defgeneric jm_isMedia_2 (this p1 p2)))
(cl-defmethod jm_isMedia_2 ((this UploadMediaSingleton) l_mediaFileType l_aMediaType)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (and (jm_isReaderMedia_2 this l_mediaFileType l_aMediaType) (jm_isWriterMedia_2 this l_mediaFileType l_aMediaType))))))

    
(unless (fboundp 'jm_isReaderMedia_2) (cl-defgeneric jm_isReaderMedia_2 (this p1 p2)))
(cl-defmethod jm_isReaderMedia_2 ((this UploadMediaSingleton) l_mediaFileType l_aMediaType)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_isMedia_3 this l_mediaFileType l_aMediaType (JR.lexicalField this 'f_readerFileTypesHashMap))))))

    
(unless (fboundp 'jm_isWriterMedia_2) (cl-defgeneric jm_isWriterMedia_2 (this p1 p2)))
(cl-defmethod jm_isWriterMedia_2 ((this UploadMediaSingleton) l_mediaFileType l_aMediaType)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_isMedia_3 this l_mediaFileType l_aMediaType (JR.lexicalField this 'f_writerFileTypesHashMap))))))

    
(unless (fboundp 'jm_isMedia_3) (cl-defgeneric jm_isMedia_3 (this p1 p2 p3)))
(cl-defmethod jm_isMedia_3 ((this UploadMediaSingleton) l_mediaFileType l_aMediaType l_hashMap)
  (let (l_mediaType)
    (cl-block jreturn
        (if (jm_containsKey_1 l_hashMap l_mediaFileType)
            (progn
            (setf l_mediaType (jm_get_1 l_hashMap l_mediaFileType))
            (if (= (JR.compareTo l_mediaType l_aMediaType) 0)
                (progn
                (cl-return-from jreturn t))
                (progn
                (cl-return-from jreturn nil))))
            (progn
            (cl-return-from jreturn nil))))))


(JR.classPackage "UploadMediaSingleton" "org.allbinary.logic.communication.http.file.upload.media")

