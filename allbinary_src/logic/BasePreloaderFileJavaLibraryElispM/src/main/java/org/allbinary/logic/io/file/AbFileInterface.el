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
;;;; package org.allbinary.logic.io.file

(defclass AbFileInterface (JObject)
  ())

(defun AbFileInterface.jnew_0 ()
  (let ((this (make-instance 'AbFileInterface)))
    (AbFileInterface.jinit_0 this)
    this))

(defun AbFileInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_canRead_0) (cl-defgeneric jm_canRead_0 (this)))
(cl-defmethod jm_canRead_0 ((this AbFileInterface))
  (JR.throw (JR.newException "AbstractMethodError" "canRead")))

    
(unless (fboundp 'jm_canWrite_0) (cl-defgeneric jm_canWrite_0 (this)))
(cl-defmethod jm_canWrite_0 ((this AbFileInterface))
  (JR.throw (JR.newException "AbstractMethodError" "canWrite")))

    
(unless (fboundp 'jm_createNewFile_0) (cl-defgeneric jm_createNewFile_0 (this)))
(cl-defmethod jm_createNewFile_0 ((this AbFileInterface))
  (JR.throw (JR.newException "AbstractMethodError" "createNewFile")))

    
(unless (fboundp 'jm_delete_0) (cl-defgeneric jm_delete_0 (this)))
(cl-defmethod jm_delete_0 ((this AbFileInterface))
  (JR.throw (JR.newException "AbstractMethodError" "delete")))

    
(unless (fboundp 'jm_deleteOnExit_0) (cl-defgeneric jm_deleteOnExit_0 (this)))
(cl-defmethod jm_deleteOnExit_0 ((this AbFileInterface))
  (JR.throw (JR.newException "AbstractMethodError" "deleteOnExit")))

    
(unless (fboundp 'jm_exists_0) (cl-defgeneric jm_exists_0 (this)))
(cl-defmethod jm_exists_0 ((this AbFileInterface))
  (JR.throw (JR.newException "AbstractMethodError" "exists")))

    
(unless (fboundp 'jm_getAbsolutePath_0) (cl-defgeneric jm_getAbsolutePath_0 (this)))
(cl-defmethod jm_getAbsolutePath_0 ((this AbFileInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getAbsolutePath")))

    
(unless (fboundp 'jm_getCanonicalPath_0) (cl-defgeneric jm_getCanonicalPath_0 (this)))
(cl-defmethod jm_getCanonicalPath_0 ((this AbFileInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getCanonicalPath")))

    
(unless (fboundp 'jm_getParent_0) (cl-defgeneric jm_getParent_0 (this)))
(cl-defmethod jm_getParent_0 ((this AbFileInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getParent")))

    
(unless (fboundp 'jm_getPath_0) (cl-defgeneric jm_getPath_0 (this)))
(cl-defmethod jm_getPath_0 ((this AbFileInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getPath")))

    
(unless (fboundp 'jm_isAbsolute_0) (cl-defgeneric jm_isAbsolute_0 (this)))
(cl-defmethod jm_isAbsolute_0 ((this AbFileInterface))
  (JR.throw (JR.newException "AbstractMethodError" "isAbsolute")))

    
(unless (fboundp 'jm_isDirectory_0) (cl-defgeneric jm_isDirectory_0 (this)))
(cl-defmethod jm_isDirectory_0 ((this AbFileInterface))
  (JR.throw (JR.newException "AbstractMethodError" "isDirectory")))

    
(unless (fboundp 'jm_isFile_0) (cl-defgeneric jm_isFile_0 (this)))
(cl-defmethod jm_isFile_0 ((this AbFileInterface))
  (JR.throw (JR.newException "AbstractMethodError" "isFile")))

    
(unless (fboundp 'jm_isHidden_0) (cl-defgeneric jm_isHidden_0 (this)))
(cl-defmethod jm_isHidden_0 ((this AbFileInterface))
  (JR.throw (JR.newException "AbstractMethodError" "isHidden")))

    
(unless (fboundp 'jm_lastModified_0) (cl-defgeneric jm_lastModified_0 (this)))
(cl-defmethod jm_lastModified_0 ((this AbFileInterface))
  (JR.throw (JR.newException "AbstractMethodError" "lastModified")))

    
(unless (fboundp 'jm_length_0) (cl-defgeneric jm_length_0 (this)))
(cl-defmethod jm_length_0 ((this AbFileInterface))
  (JR.throw (JR.newException "AbstractMethodError" "length")))

    
(unless (fboundp 'jm_list_0) (cl-defgeneric jm_list_0 (this)))
(cl-defmethod jm_list_0 ((this AbFileInterface))
  (JR.throw (JR.newException "AbstractMethodError" "list")))

    
(unless (fboundp 'jm_listWithFilter_1) (cl-defgeneric jm_listWithFilter_1 (this p1)))
(cl-defmethod jm_listWithFilter_1 ((this AbFileInterface) l_filter)
  (JR.throw (JR.newException "AbstractMethodError" "listWithFilter")))

    
(unless (fboundp 'jm_mkdir_0) (cl-defgeneric jm_mkdir_0 (this)))
(cl-defmethod jm_mkdir_0 ((this AbFileInterface))
  (JR.throw (JR.newException "AbstractMethodError" "mkdir")))

    
(unless (fboundp 'jm_mkdirs_0) (cl-defgeneric jm_mkdirs_0 (this)))
(cl-defmethod jm_mkdirs_0 ((this AbFileInterface))
  (JR.throw (JR.newException "AbstractMethodError" "mkdirs")))

    
(unless (fboundp 'jm_setLastModified_1) (cl-defgeneric jm_setLastModified_1 (this p1)))
(cl-defmethod jm_setLastModified_1 ((this AbFileInterface) l_time)
  (JR.throw (JR.newException "AbstractMethodError" "setLastModified")))

    
(unless (fboundp 'jm_setReadOnly_0) (cl-defgeneric jm_setReadOnly_0 (this)))
(cl-defmethod jm_setReadOnly_0 ((this AbFileInterface))
  (JR.throw (JR.newException "AbstractMethodError" "setReadOnly")))

    
(unless (fboundp 'jm_toString_0) (cl-defgeneric jm_toString_0 (this)))
(cl-defmethod jm_toString_0 ((this AbFileInterface))
  (JR.throw (JR.newException "AbstractMethodError" "toString")))

    
(unless (fboundp 'jm_toURI_0) (cl-defgeneric jm_toURI_0 (this)))
(cl-defmethod jm_toURI_0 ((this AbFileInterface))
  (JR.throw (JR.newException "AbstractMethodError" "toURI")))


(JR.classPackage "AbFileInterface" "org.allbinary.logic.io.file")

