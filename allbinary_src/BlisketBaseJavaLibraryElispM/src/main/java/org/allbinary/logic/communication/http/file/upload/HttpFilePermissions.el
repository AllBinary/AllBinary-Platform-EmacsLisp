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
;;;; package org.allbinary.logic.communication.http.file.upload

(defclass HttpFilePermissions (JObject)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)
   (f_file :initform nil)
   (f_userRoles :initform nil)))

    
(defun HttpFilePermissions.jnew_1 (l_fullPath)
  (let ((this (make-instance 'HttpFilePermissions)))
    (HttpFilePermissions.jinit_1 this l_fullPath)
    this))

(defun HttpFilePermissions.jinit_1 (this l_fullPath)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    
    (setf (slot-value this 'f_userRoles) (BasicArrayListD.jnew_0))
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_file) (AbFile.jm_createAbFileFromAbPath_1 (AbPath.jnew_2 (jm_toFileSystemString_0 l_fullPath) (slot-value (FileUploadData.jm_getInstance_0) 'f_FILE))))
        (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEWERROR))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "Loading Privileges: " (jm_toFileSystemString_0 l_fullPath)) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR))))
        (if (jm_isFile_0 this)
            (progn
            (jm_add_1 (JR.lexicalField this 'f_userRoles) (slot-value (BasicUserRoleFactory.jm_getInstance_0) 'f_ADMINISTRATOR))))
        (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEWERROR))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "User Roles: " (JR.str (JR.lexicalField this 'f_userRoles))) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR))))))
  this)

    
(unless (fboundp 'jm_isFile_0) (cl-defgeneric jm_isFile_0 (this)))
(cl-defmethod jm_isFile_0 ((this HttpFilePermissions))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_isFile_0 (JR.lexicalField this 'f_file))))))

    
(unless (fboundp 'jm_getUserRoles_0) (cl-defgeneric jm_getUserRoles_0 (this)))
(cl-defmethod jm_getUserRoles_0 ((this HttpFilePermissions))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_userRoles)))))


(JR.classPackage "HttpFilePermissions" "org.allbinary.logic.communication.http.file.upload")

