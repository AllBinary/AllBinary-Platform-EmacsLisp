;;; -*- lexical-binding: t; -*-
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.logic.visual.media

;import com.sun.imageio.plugins.common.ImageUtil;
(defclass MediaUtil (JObject)
  ((f_logUtil :initform nil)))

(defvar MediaUtil.jcell_instance :jnone)
(defun MediaUtil.jstatic_instance ()
  (when (eq MediaUtil.jcell_instance :jnone) (setq MediaUtil.jcell_instance nil) (setq MediaUtil.jcell_instance (MediaUtil.jnew_0)))
  MediaUtil.jcell_instance)
(defun MediaUtil.jset_instance (value) (setq MediaUtil.jcell_instance value))
(gv-define-simple-setter MediaUtil.jstatic_instance MediaUtil.jset_instance)

    
(defun MediaUtil.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (MediaUtil.jstatic_instance)))))

    
(defun MediaUtil.jnew_0 ()
  (let ((this (make-instance 'MediaUtil)))
    (MediaUtil.jinit_0 this)
    this))

(defun MediaUtil.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_saveImageFile_6) (cl-defgeneric jm_saveImageFile_6 (this p1 p2 p3 p4 p5 p6)))
(cl-defmethod jm_saveImageFile_6 ((this MediaUtil) l_originalImageFile l_newImageFileName l_category l_mediaData l_newWidth l_newHeight)
  (let (l_bufferedImage l_hashMap l_imageFile l_imageUtil l_newBufferedImage l_isWritten l_commonLabels l_stringBuffer)
    (cl-block jreturn
        (if (or (null l_originalImageFile) (not (jm_isFile_0 l_originalImageFile)))
            (progn
            (JR.throw (JR.newException "Exception" "Original Image File Does Not Exist."))))
        (setf l_bufferedImage (ImageIOUtil.jm_read_1 l_originalImageFile))
        (if (null l_bufferedImage)
            (progn
            (JR.throw (JR.newException "Exception" "Unable to find ImageReader for this file."))))
        (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEW))
            (progn
            (setf l_hashMap (jm_getImageBufferPropertyHashMap_1 this l_bufferedImage))
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "Image Properties: " (jm_toString_0 l_hashMap)) this "saveImageFile()")))
        (setf l_imageFile (AbFile.jm_createAbFile_1 (JR.concat l_category l_newImageFileName)))
        (jm_createNewFile_0 l_imageFile)
        (setf l_imageUtil (ImageUtil.jm_getInstance_0))
        (setf l_newBufferedImage (jm_createBufferedImageForSave_3 l_imageUtil l_bufferedImage l_newWidth l_newHeight))
        (setf l_isWritten (ImageIOUtil.jm_write_3 l_newBufferedImage (jm_getName_0 l_mediaData) l_imageFile))
        (if (not l_isWritten)
            (progn
            (JR.throw (JR.newException "Exception" "Unable to write."))))
        (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEW))
            (progn
            (setf l_commonLabels (CommonLabels.jm_getInstance_0))
            (setf l_stringBuffer (StringMaker.jnew_0))
            (jm_append_1 l_stringBuffer "Get Path: ")
            (jm_append_1 l_stringBuffer (jm_getPath_0 l_originalImageFile))
            (jm_append_1 l_stringBuffer (JR.unescape "\\nNewImageFileName: "))
            (jm_append_1 l_stringBuffer l_newImageFileName)
            (jm_append_1 l_stringBuffer (JR.unescape "\\nCategory: "))
            (jm_append_1 l_stringBuffer l_category)
            (jm_append_1 l_stringBuffer (JR.unescape "\\nSave File Type: "))
            (jm_append_1 l_stringBuffer (jm_getName_0 l_mediaData))
            (jm_append_1 (jm_append_1 l_stringBuffer (JR.unescape "\\nNew")) (slot-value l_commonLabels 'f_WIDTH_LABEL))
            (jm_appendint_1 l_stringBuffer l_newWidth)
            (jm_append_1 (jm_append_1 l_stringBuffer (JR.unescape "\\nNew")) (slot-value l_commonLabels 'f_HEIGHT_LABEL))
            (jm_appendint_1 l_stringBuffer l_newHeight)
            (jm_append_1 l_stringBuffer (JR.unescape "\\nFile Length: "))
            (jm_appendlong_1 l_stringBuffer (JR.i64 (jm_length_0 l_originalImageFile)))
            (jm_append_1 l_stringBuffer (JR.unescape "\\nNew File Length: "))
            (jm_appendlong_1 l_stringBuffer (JR.i64 (jm_length_0 l_imageFile)))
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 l_stringBuffer) this "saveImageFile()"))))))

    
(defun MediaUtil.jm_getImageBufferPropertyHashMap_1 (l_bufferedImage)
  (let (l_hashMap l_propertyStringArray l_propertyObject l_index)
    (cl-block jreturn
        (setf l_hashMap (jm_createHashMap_0 (StdUtil.jm_getInstance_0)))
        (setf l_propertyStringArray (jm_getPropertyNames_0 l_bufferedImage))
        (if (not (null l_propertyStringArray))
            (progn
            (progn
                (setf l_index 0)
                (cl-block jbreak (while (< l_index (length l_propertyStringArray))
                    (cl-block jcontinue
                (setf l_propertyObject (jm_getProperty_1 l_bufferedImage (aref l_propertyStringArray l_index)))
                (jm_put_2 l_hashMap (aref l_propertyStringArray l_index) (JR.toString l_propertyObject)))
                    (setf l_index (JR.i32 (+ l_index 1))))))))
        (cl-return-from jreturn l_hashMap))))


(JR.classPackage "MediaUtil" "org.allbinary.logic.visual.media")

