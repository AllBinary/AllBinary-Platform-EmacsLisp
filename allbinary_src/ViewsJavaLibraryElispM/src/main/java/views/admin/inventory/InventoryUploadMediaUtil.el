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
;;;; package views.admin.inventory

(defclass InventoryUploadMediaUtil (JObject)
  ((f_logUtil :initform nil)
   (f_mediaUtil :initform nil)
   (f_LARGEWIDTH :initform 0)
   (f_LARGEHEIGHT :initform 0)
   (f_MEDIUMWIDTH :initform 0)
   (f_MEDIUMHEIGHT :initform 0)
   (f_SMALLWIDTH :initform 0)
   (f_SMALLHEIGHT :initform 0)
   (f_SMALL :initform nil)
   (f_MEDIUM :initform nil)
   (f_LARGE :initform nil)
   (f_storeFrontInterface :initform nil)
   (f_itemInterface :initform nil)))

    
(defun InventoryUploadMediaUtil.jnew_2 (l_storeFrontInterface l_itemInterface)
  (let ((this (make-instance 'InventoryUploadMediaUtil)))
    (InventoryUploadMediaUtil.jinit_2 this l_storeFrontInterface l_itemInterface)
    this))

(defun InventoryUploadMediaUtil.jinit_2 (this l_storeFrontInterface l_itemInterface)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_mediaUtil) (MediaUtil.jm_getInstance_0))
    (setf (slot-value this 'f_LARGEWIDTH) 1024)
    (setf (slot-value this 'f_LARGEHEIGHT) 1024)
    (setf (slot-value this 'f_MEDIUMWIDTH) 256)
    (setf (slot-value this 'f_MEDIUMHEIGHT) 256)
    (setf (slot-value this 'f_SMALLWIDTH) 128)
    (setf (slot-value this 'f_SMALLHEIGHT) 128)
    (setf (slot-value this 'f_SMALL) "Small")
    (setf (slot-value this 'f_MEDIUM) "Medium")
    (setf (slot-value this 'f_LARGE) "Large")
    
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_storeFrontInterface) l_storeFrontInterface)
        (setf (JR.lexicalField this 'f_itemInterface) l_itemInterface)))
  this)

    
(unless (fboundp 'jm_saveFiles_3) (cl-defgeneric jm_saveFiles_3 (this p1 p2 p3)))
(cl-defmethod jm_saveFiles_3 ((this InventoryUploadMediaUtil) l_byteArray l_fileName l_mediaData)
  (let (l_fileUtil l_stringBuffer l_fullPath l_imageDirectoryFile l_originalImageFile l_uploadMedia l_isMediaSupported l_defaultMediaData l_isMediaResizable l_isConvertable l_smallImageFile l_mediumImageFile l_largeImageFile l_commonStrings)
    (cl-block jreturn
        (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_CATEGORY))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "Start FileName: " l_fileName) this "saveFiles()")))
        (if (jm_isEmpty_1 (StringValidationUtil.jm_getInstance_0) l_fileName)
            (progn
            (JR.throw (JR.newException "Exception" "Image File Name Was Null"))))
        (setf l_fileUtil (FileUtil.jm_getInstance_0))
        (setf l_stringBuffer (StringMaker.jnew_0))
        (jm_append_1 l_stringBuffer (URLGLOBALS.jm_getWebappPath_0))
        (jm_append_1 l_stringBuffer (jm_getCurrentHostNamePath_0 (JR.lexicalField this 'f_storeFrontInterface)))
        (jm_append_1 l_stringBuffer (jm_getCategory_0 (JR.lexicalField this 'f_itemInterface)))
        (setf l_fullPath (jm_toString_0 l_stringBuffer))
        (setf l_imageDirectoryFile (AbFile.jm_createAbFile_1 l_fullPath))
        (if (not (jm_isDirectory_0 l_imageDirectoryFile))
            (progn
            (JR.throw (JR.newException "Exception" "Unable to save file to non existant directory"))))
        (jm_delete_2 l_stringBuffer 0 (jm_length_0 l_stringBuffer))
        (jm_append_1 l_stringBuffer l_fullPath)
        (jm_append_1 l_stringBuffer l_fileName)
        (jm_append_1 l_stringBuffer (slot-value (AbPathData.jm_getInstance_0) 'f_EXTENSION_SEP))
        (jm_append_1 l_stringBuffer (jm_getName_0 l_mediaData))
        (setf l_originalImageFile (AbFile.jm_createAbFile_1 (jm_toString_0 l_stringBuffer)))
        (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_CATEGORY))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "Saving Original Image: " (JR.str l_originalImageFile)) this "saveFiles()")))
        (jm_createNewFile_0 l_originalImageFile)
        (jm_write_2 l_fileUtil (ByteArrayInputStream.jnew_1 l_byteArray) l_originalImageFile)
        (setf l_uploadMedia (UploadMediaSingleton.jm_getInstance_0))
        (setf l_isMediaSupported (or (jm_isWriterSupported_1 l_uploadMedia (jm_getName_0 l_mediaData)) (jm_isReaderSupported_1 l_uploadMedia (jm_getName_0 l_mediaData))))
        (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_CATEGORY))
            (progn
            (jm_delete_2 l_stringBuffer 0 (jm_length_0 l_stringBuffer))
            (jm_append_1 l_stringBuffer "Is Image Type: ")
            (jm_append_1 l_stringBuffer (jm_getName_0 l_mediaData))
            (jm_append_1 l_stringBuffer " supported: ")
            (jm_appendboolean_1 l_stringBuffer l_isMediaSupported)
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 l_stringBuffer) this "saveFiles()")))
        (setf l_defaultMediaData (MediaData.jm_getDefault_0))
        (jm_setFileNames_1 this l_fileName)
        (if l_isMediaSupported
            (progn
            (setf l_isMediaResizable (jm_isWriterMedia_2 l_uploadMedia (jm_getName_0 l_mediaData) (slot-value (MediaTypeData.jm_getInstance_0) 'f_RESIZABLE_MEDIA)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_CATEGORY))
                (progn
                (jm_delete_2 l_stringBuffer 0 (jm_length_0 l_stringBuffer))
                (jm_append_1 l_stringBuffer "Is ")
                (jm_append_1 l_stringBuffer (jm_toString_0 l_mediaData))
                (jm_append_1 l_stringBuffer " Image Resize Supported:")
                (jm_appendboolean_1 l_stringBuffer (jm_isSupported_1 l_uploadMedia (jm_getName_0 l_mediaData)))
                (jm_append_1 l_stringBuffer " WriterMedia: ")
                (jm_appendboolean_1 l_stringBuffer l_isMediaResizable)
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 l_stringBuffer) this "saveFiles()")))
            (if l_isMediaResizable
                (progn
                (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_CATEGORY))
                    (progn
                    (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "Saving Small Image: " (jm_getSmallImage_0 (JR.lexicalField this 'f_itemInterface))) this "saveFiles()")))
                (jm_saveImageFile_6 (JR.lexicalField this 'f_mediaUtil) l_originalImageFile (jm_getSmallImage_0 (JR.lexicalField this 'f_itemInterface)) l_fullPath l_mediaData (JR.lexicalField this 'f_SMALLWIDTH) (JR.lexicalField this 'f_SMALLHEIGHT))
                (jm_saveImageFile_6 (JR.lexicalField this 'f_mediaUtil) l_originalImageFile (jm_getMediumImage_0 (JR.lexicalField this 'f_itemInterface)) l_fullPath l_mediaData (JR.lexicalField this 'f_MEDIUMWIDTH) (JR.lexicalField this 'f_MEDIUMHEIGHT))
                (jm_saveImageFile_6 (JR.lexicalField this 'f_mediaUtil) l_originalImageFile (jm_getLargeImage_0 (JR.lexicalField this 'f_itemInterface)) l_fullPath l_mediaData (JR.lexicalField this 'f_LARGEWIDTH) (JR.lexicalField this 'f_LARGEHEIGHT)))
                (progn
                (setf l_isConvertable (jm_isConvertableTo_1 l_mediaData l_defaultMediaData))
                (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_CATEGORY))
                    (progn
                    (jm_delete_2 l_stringBuffer 0 (jm_length_0 l_stringBuffer))
                    (jm_append_1 l_stringBuffer "Converting: ")
                    (jm_append_1 l_stringBuffer (jm_getName_0 l_defaultMediaData))
                    (jm_append_1 l_stringBuffer " into ")
                    (jm_append_1 l_stringBuffer (jm_getName_0 l_mediaData))
                    (jm_append_1 l_stringBuffer " if Convertable is it: ")
                    (jm_appendboolean_1 l_stringBuffer l_isConvertable)
                    (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 l_stringBuffer) this "saveFiles()")))
                (if l_isConvertable
                    (progn
                    (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_CATEGORY))
                        (progn
                        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "Saving Small Image: " (jm_getSmallImage_0 (JR.lexicalField this 'f_itemInterface))) this "saveFiles()")))
                    (jm_saveImageFile_6 (JR.lexicalField this 'f_mediaUtil) l_originalImageFile (jm_getSmallImage_0 (JR.lexicalField this 'f_itemInterface)) l_fullPath l_defaultMediaData (JR.lexicalField this 'f_SMALLWIDTH) (JR.lexicalField this 'f_SMALLHEIGHT))
                    (jm_saveImageFile_6 (JR.lexicalField this 'f_mediaUtil) l_originalImageFile (jm_getMediumImage_0 (JR.lexicalField this 'f_itemInterface)) l_fullPath l_defaultMediaData (JR.lexicalField this 'f_MEDIUMWIDTH) (JR.lexicalField this 'f_MEDIUMHEIGHT))
                    (jm_saveImageFile_6 (JR.lexicalField this 'f_mediaUtil) l_originalImageFile (jm_getLargeImage_0 (JR.lexicalField this 'f_itemInterface)) l_fullPath l_defaultMediaData (JR.lexicalField this 'f_LARGEWIDTH) (JR.lexicalField this 'f_LARGEHEIGHT)))
                    (progn
                    (setf l_smallImageFile (AbFile.jm_createAbFile_1 (jm_getSmallImage_0 (JR.lexicalField this 'f_itemInterface))))
                    (jm_createNewFile_0 l_smallImageFile)
                    (jm_write_2 l_fileUtil (ByteArrayInputStream.jnew_1 l_byteArray) l_smallImageFile)
                    (setf l_mediumImageFile (AbFile.jm_createAbFile_1 (jm_getMediumImage_0 (JR.lexicalField this 'f_itemInterface))))
                    (jm_createNewFile_0 l_smallImageFile)
                    (jm_write_2 l_fileUtil (ByteArrayInputStream.jnew_1 l_byteArray) l_mediumImageFile)
                    (setf l_largeImageFile (AbFile.jm_createAbFile_1 (jm_getSmallImage_0 (JR.lexicalField this 'f_itemInterface))))
                    (jm_createNewFile_0 l_largeImageFile)
                    (jm_write_2 l_fileUtil (ByteArrayInputStream.jnew_1 l_byteArray) l_largeImageFile)))))))
        (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_CATEGORY))
            (progn
            (setf l_commonStrings (CommonStrings.jm_getInstance_0))
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value l_commonStrings 'f_END) this "saveFiles()")))
        (cl-return-from jreturn (JR.lexicalField this 'f_itemInterface)))))

    
(unless (fboundp 'jm_setFileNames_1) (cl-defgeneric jm_setFileNames_1 (this p1)))
(cl-defmethod jm_setFileNames_1 ((this InventoryUploadMediaUtil) l_fileName)
  (let (l_stringBuffer l_END l_newImageFileName)
    (cl-block jreturn
        (setf l_stringBuffer (StringMaker.jnew_0))
        (jm_append_1 l_stringBuffer (jm_getId_0 (JR.lexicalField this 'f_itemInterface)))
        (jm_append_1 l_stringBuffer (slot-value (AbPathData.jm_getInstance_0) 'f_EXTENSION_SEP))
        (jm_append_1 l_stringBuffer (jm_getName_0 (MediaData.jm_getDefault_0)))
        (setf l_END (jm_toString_0 l_stringBuffer))
        (jm_delete_2 l_stringBuffer 0 (jm_length_0 l_stringBuffer))
        (jm_append_1 l_stringBuffer l_fileName)
        (jm_append_1 l_stringBuffer (JR.lexicalField this 'f_SMALL))
        (jm_append_1 l_stringBuffer l_END)
        (setf l_newImageFileName (jm_toString_0 l_stringBuffer))
        (jm_setSmallImage_1 (JR.lexicalField this 'f_itemInterface) l_newImageFileName)
        (jm_delete_2 l_stringBuffer 0 (jm_length_0 l_stringBuffer))
        (jm_append_1 l_stringBuffer l_fileName)
        (jm_append_1 l_stringBuffer (JR.lexicalField this 'f_MEDIUM))
        (jm_append_1 l_stringBuffer l_END)
        (setf l_newImageFileName (jm_toString_0 l_stringBuffer))
        (jm_setMediumImage_1 (JR.lexicalField this 'f_itemInterface) l_newImageFileName)
        (jm_delete_2 l_stringBuffer 0 (jm_length_0 l_stringBuffer))
        (jm_append_1 l_stringBuffer l_fileName)
        (jm_append_1 l_stringBuffer (JR.lexicalField this 'f_LARGE))
        (jm_append_1 l_stringBuffer l_END)
        (setf l_newImageFileName (jm_toString_0 l_stringBuffer))
        (jm_setLargeImage_1 (JR.lexicalField this 'f_itemInterface) l_newImageFileName))))


(JR.classPackage "InventoryUploadMediaUtil" "views.admin.inventory")

