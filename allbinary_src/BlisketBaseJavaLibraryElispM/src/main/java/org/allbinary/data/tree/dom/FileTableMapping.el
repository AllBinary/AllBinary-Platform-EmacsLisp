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
;;;; package org.allbinary.data.tree.dom

(defclass FileTableMapping (JObject)
  ((f_file :initform nil)))

(JR.registerInterfaces (quote FileTableMapping) (quote (TableMappingInterface )))

    
(defun FileTableMapping.jnew_1 (l_file)
  (let ((this (make-instance 'FileTableMapping)))
    (FileTableMapping.jinit_1 this l_file)
    this))

(defun FileTableMapping.jinit_1 (this l_file)
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_file) l_file)))
  this)

    
(unless (fboundp 'jm_getKey_0) (cl-defgeneric jm_getKey_0 (this)))
(cl-defmethod jm_getKey_0 ((this FileTableMapping))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getPath_0 (JR.lexicalField this 'f_file))))))

    
(unless (fboundp 'jm_toVector_0) (cl-defgeneric jm_toVector_0 (this)))
(cl-defmethod jm_toVector_0 ((this FileTableMapping))
  (let (l_filePropertyVector)
    (cl-block jreturn
        (setf l_filePropertyVector (BasicArrayListD.jnew_0))
        (jm_add_1 l_filePropertyVector (jm_getAbsolutePath_0 (JR.lexicalField this 'f_file)))
        (jm_add_1 l_filePropertyVector (jm_getCanonicalPath_0 (JR.lexicalField this 'f_file)))
        (jm_add_1 l_filePropertyVector (jm_getName_0 (JR.lexicalField this 'f_file)))
        (jm_add_1 l_filePropertyVector (jm_getParent_0 (JR.lexicalField this 'f_file)))
        (jm_add_1 l_filePropertyVector (jm_getPath_0 (JR.lexicalField this 'f_file)))
        (cl-return-from jreturn l_filePropertyVector))))

    
(unless (fboundp 'jm_toHashMap_0) (cl-defgeneric jm_toHashMap_0 (this)))
(cl-defmethod jm_toHashMap_0 ((this FileTableMapping))
  (let (l_filePropertyHashMap l_pathData l_pathUtil l_rootFileName l_fileData)
    (cl-block jreturn
        (setf l_filePropertyHashMap (jm_createHashMap_0 (StdUtil.jm_getInstance_0)))
        (setf l_pathData (AbPathData.jm_getInstance_0))
        (setf l_pathUtil (PathUtil.jm_getInstance_0))
        (setf l_rootFileName (jm_getNameFromPath_1 l_pathData (jm_getWithoutExtension_1 l_pathUtil (jm_getPath_0 (JR.lexicalField this 'f_file)))))
        (setf l_fileData (FileData.jm_getInstance_0))
        (jm_put_2 l_filePropertyHashMap (slot-value l_fileData 'f_ROOT_NAME) l_rootFileName)
        (jm_put_2 l_filePropertyHashMap (slot-value l_fileData 'f_ISFILE) (JR.toString (JR.boolean (jm_isFile_0 (JR.lexicalField this 'f_file)))))
        (jm_put_2 l_filePropertyHashMap (slot-value l_fileData 'f_ISDIRECTORY) (JR.toString (JR.boolean (jm_isDirectory_0 (JR.lexicalField this 'f_file)))))
        (jm_put_2 l_filePropertyHashMap (slot-value l_fileData 'f_ISHIDDEN) (JR.toString (JR.boolean (jm_isHidden_0 (JR.lexicalField this 'f_file)))))
        (jm_put_2 l_filePropertyHashMap (slot-value l_fileData 'f_ISABSOLUTE) (JR.toString (JR.boolean (jm_isAbsolute_0 (JR.lexicalField this 'f_file)))))
        (jm_put_2 l_filePropertyHashMap (slot-value l_fileData 'f_ABSOLUTE_PATH) (jm_getAbsolutePath_0 (JR.lexicalField this 'f_file)))
        (jm_put_2 l_filePropertyHashMap (slot-value l_fileData 'f_CANONICAL_PATH) (jm_getCanonicalPath_0 (JR.lexicalField this 'f_file)))
        (jm_put_2 l_filePropertyHashMap (slot-value l_fileData 'f_NAME) (jm_getName_0 (JR.lexicalField this 'f_file)))
        (jm_put_2 l_filePropertyHashMap (slot-value l_fileData 'f_PARENT) (jm_getParent_0 (JR.lexicalField this 'f_file)))
        (jm_put_2 l_filePropertyHashMap (slot-value l_fileData 'f_PATH) (jm_getPath_0 (JR.lexicalField this 'f_file)))
        (cl-return-from jreturn l_filePropertyHashMap))))
(JR.inheritStatics "FileTableMapping" "TableMappingInterface")


(JR.classPackage "FileTableMapping" "org.allbinary.data.tree.dom")

