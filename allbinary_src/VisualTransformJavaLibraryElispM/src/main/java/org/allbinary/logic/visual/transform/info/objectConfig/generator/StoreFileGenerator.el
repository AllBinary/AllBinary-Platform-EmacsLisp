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
;;;; package org.allbinary.logic.visual.transform.info.objectConfig.generator

(defclass StoreFileGenerator (TransformInfoObjectConfigGenerator)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)
   (f_output :initform nil)
   (f_fileAbPath :initform nil)
   (f_file :initform nil)))

    
(defun StoreFileGenerator.jnew_1 (l_transformInfoInterface)
  (let ((this (make-instance 'StoreFileGenerator)))
    (StoreFileGenerator.jinit_1 this l_transformInfoInterface)
    this))

(defun StoreFileGenerator.jinit_1 (this l_transformInfoInterface)
  (JR.superInit "TransformInfoObjectConfigGenerator" 0 this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    
    
    
  (let (l_httpTransformInfoInterface l_weblisketSession l_stringBuffer l_abPath l_fileName l_stringValidationUtil l_transformInfoHttpStoreInterface l_outputMappingHashMap l_replace l_tempOutput)
    (cl-block jreturn
        (setf l_httpTransformInfoInterface l_transformInfoInterface)
        (setf l_weblisketSession (WeblisketSession.jnew_2 (jm_getPropertiesHashMap_0 l_httpTransformInfoInterface) (jm_getPageContext_0 l_httpTransformInfoInterface)))
        (setf l_stringBuffer (StringMaker.jnew_0))
        (jm_append_1 l_stringBuffer (URLGLOBALS.jm_getWebappPath_0))
        (jm_append_1 l_stringBuffer (jm_getStoreName_0 l_weblisketSession))
        (jm_append_1 l_stringBuffer (slot-value (AbPathData.jm_getInstance_0) 'f_SEPARATOR))
        (setf l_abPath (AbPath.jnew_2 (jm_toString_0 l_stringBuffer) (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING)))
        (setf l_fileName (jm_get_1 (jm_getPropertiesHashMap_0 l_httpTransformInfoInterface) (slot-value (InputOutputTypeData.jm_getInstance_0) 'f_FILE)))
        (setf l_stringValidationUtil (StringValidationUtil.jm_getInstance_0))
        (if (jm_isEmpty_1 l_stringValidationUtil l_fileName)
            (progn
            (setf l_transformInfoHttpStoreInterface l_transformInfoInterface)
            (setf l_fileName (jm_substring_1 (jm_getName_0 l_transformInfoInterface) (JR.i32 (+ (jm_length_0 (jm_getStoreName_0 l_transformInfoHttpStoreInterface)) 1))))
            (setf l_outputMappingHashMap (jm_createHashMap_0 (StdUtil.jm_getInstance_0)))
            (jm_put_2 l_outputMappingHashMap (slot-value (TransformInfosData.jm_getInstance_0) 'f_PREVIEW) "Preview")
            (jm_put_2 l_outputMappingHashMap (slot-value (TransformInfosData.jm_getInstance_0) 'f_SMALL_PREVIEW) "SmallPreview")
            (jm_put_2 l_outputMappingHashMap (slot-value (CommonSeps.jm_getInstance_0) 'f_SPACE) (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING))
            (setf l_replace (Replace.jnew_1 l_outputMappingHashMap))
            (setf l_fileName (jm_all_1 l_replace l_fileName))))
        (if (jm_isEmpty_1 l_stringValidationUtil l_fileName)
            (progn
            (JR.throw (JR.newException "Exception" "TransformInfoObjectConfigGenerator FileName Not Specified"))))
        (setf l_tempOutput (jm_get_1 (jm_getPropertiesHashMap_0 l_httpTransformInfoInterface) (slot-value (InputOutputTypeData.jm_getInstance_0) 'f_NAME)))
        (if (jm_isEmpty_1 l_stringValidationUtil l_tempOutput)
            (progn
            (setf l_tempOutput (slot-value (InputOutputTypeData.jm_getInstance_0) 'f_DEFAULT))))
        (setf (JR.lexicalField this 'f_output) l_tempOutput)
        (if (jm_isEmpty_1 l_stringValidationUtil (JR.lexicalField this 'f_output))
            (progn
            (JR.throw (JR.newException "Exception" "TransformInfoObjectConfigGenerator Output=extension Not Specified"))))
        (setf l_stringBuffer (StringMaker.jnew_0))
        (jm_append_1 l_stringBuffer l_fileName)
        (jm_append_1 l_stringBuffer (slot-value (AbPathData.jm_getInstance_0) 'f_EXTENSION_SEP))
        (jm_append_1 l_stringBuffer (JR.lexicalField this 'f_output))
        (setf l_abPath (AbPath.jnew_2 (jm_toString_0 l_abPath) (jm_toString_0 l_stringBuffer)))
        (setf (JR.lexicalField this 'f_fileAbPath) l_abPath)
        (setf (JR.lexicalField this 'f_file) (AbFile.jm_createAbFileFromAbPath_1 (JR.lexicalField this 'f_fileAbPath)))
        (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEW))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "File: " (jm_toString_0 (JR.lexicalField this 'f_fileAbPath))) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR))))))
  this)

    
(unless (fboundp 'jm_process_1) (cl-defgeneric jm_process_1 (this p1)))
(cl-defmethod jm_process_1 ((this StoreFileGenerator) l_input)
  (let (l_inputStream)
    (cl-block jreturn
        (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEW))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) "Processing" this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_PROCESS))))
        (if (not (jm_exists_0 (JR.lexicalField this 'f_file)))
            (progn
            (jm_createNewFile_0 (JR.lexicalField this 'f_file))))
        (if (jm_exists_0 (JR.lexicalField this 'f_file))
            (progn
            (setf l_inputStream (ByteArrayInputStream.jnew_1 (JR.getBytes l_input)))
            (jm_write_2 (FileUtil.jm_getInstance_0) l_inputStream (JR.lexicalField this 'f_file)))
            (progn
            (JR.throw (JR.newException "Exception" (JR.concat "Could Not Create: " (jm_toString_0 (JR.lexicalField this 'f_fileAbPath)))))))
        (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEW))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) "Processed" this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_PROCESS))))
        (cl-return-from jreturn (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING)))))
(JR.inheritStatics "StoreFileGenerator" "TransformInfoObjectConfigGenerator")


(JR.classPackage "StoreFileGenerator" "org.allbinary.logic.visual.transform.info.objectConfig.generator")

