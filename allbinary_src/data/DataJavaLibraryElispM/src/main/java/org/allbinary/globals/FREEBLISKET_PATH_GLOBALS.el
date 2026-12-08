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
;;;; package org.allbinary.globals

(defclass FREEBLISKET_PATH_GLOBALS (JObject)
  ((f_INSTALLPATH :initform nil)
   (f_XSLPATH :initform nil)
   (f_TEMPLATEPATH :initform nil)
   (f_STYLEPATH :initform nil)
   (f_THEMEPATH :initform nil)
   (f_DBINITPATH :initform nil)
   (f_LINEDATAPATH :initform nil)
   (f_CONFIGURATIONPATH :initform nil)
   (f_USERCONFIGURATIONPATH :initform nil)
   (f_CONTEXTCONFIGURATIONPATH :initform nil)
   (f_LICENSEERRORPAGE :initform nil)
   (f_ERRORPAGE :initform nil)))

(defvar FREEBLISKET_PATH_GLOBALS.jcell_instance :jnone)
(defun FREEBLISKET_PATH_GLOBALS.jstatic_instance ()
  (when (eq FREEBLISKET_PATH_GLOBALS.jcell_instance :jnone) (setq FREEBLISKET_PATH_GLOBALS.jcell_instance nil) (setq FREEBLISKET_PATH_GLOBALS.jcell_instance (FREEBLISKET_PATH_GLOBALS.jnew_0)))
  FREEBLISKET_PATH_GLOBALS.jcell_instance)
(defun FREEBLISKET_PATH_GLOBALS.jset_instance (value) (setq FREEBLISKET_PATH_GLOBALS.jcell_instance value))
(gv-define-simple-setter FREEBLISKET_PATH_GLOBALS.jstatic_instance FREEBLISKET_PATH_GLOBALS.jset_instance)

    
(defun FREEBLISKET_PATH_GLOBALS.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (FREEBLISKET_PATH_GLOBALS.jstatic_instance)))))

    
(defun FREEBLISKET_PATH_GLOBALS.jnew_0 ()
  (let ((this (make-instance 'FREEBLISKET_PATH_GLOBALS)))
    (FREEBLISKET_PATH_GLOBALS.jinit_0 this)
    this))

(defun FREEBLISKET_PATH_GLOBALS.jinit_0 (this)
    
    
    (setf (slot-value this 'f_TEMPLATEPATH) (JR.concat "template" (slot-value (AbPathData.jm_getInstance_0) 'f_SEPARATOR)))
    (setf (slot-value this 'f_STYLEPATH) (JR.concat (JR.concat (JR.lexicalField this 'f_TEMPLATEPATH) "style") (slot-value (AbPathData.jm_getInstance_0) 'f_SEPARATOR)))
    (setf (slot-value this 'f_THEMEPATH) (JR.concat (JR.concat (JR.lexicalField this 'f_STYLEPATH) "theme") (slot-value (AbPathData.jm_getInstance_0) 'f_SEPARATOR)))
    (setf (slot-value this 'f_DBINITPATH) (JR.concat (JR.concat (slot-value (PATH_GLOBALS.jm_getInstance_0) 'f_INIT_PATH) "db") (slot-value (AbPathData.jm_getInstance_0) 'f_SEPARATOR)))
    (setf (slot-value this 'f_LINEDATAPATH) (JR.concat (JR.concat (slot-value (PATH_GLOBALS.jm_getInstance_0) 'f_INIT_PATH) "lineData") (slot-value (AbPathData.jm_getInstance_0) 'f_SEPARATOR)))
    
    
    
    (setf (slot-value this 'f_LICENSEERRORPAGE) "LicensingError.jsp")
    (setf (slot-value this 'f_ERRORPAGE) "Error.jsp")
  (let (l_stringBuffer)
    (cl-block jreturn
        (setf l_stringBuffer (StringMaker.jnew_0))
        (jm_append_1 l_stringBuffer "install")
        (jm_append_1 l_stringBuffer (slot-value (AbPathData.jm_getInstance_0) 'f_SEPARATOR))
        (setf (JR.lexicalField this 'f_INSTALLPATH) (jm_toString_0 l_stringBuffer))
        (jm_delete_2 l_stringBuffer 0 (jm_length_0 l_stringBuffer))
        (jm_append_1 l_stringBuffer (slot-value (PATH_GLOBALS.jm_getInstance_0) 'f_INIT_PATH))
        (jm_append_1 l_stringBuffer "views")
        (jm_append_1 l_stringBuffer (slot-value (AbPathData.jm_getInstance_0) 'f_SEPARATOR))
        (setf (JR.lexicalField this 'f_XSLPATH) (jm_toString_0 l_stringBuffer))
        (jm_delete_2 l_stringBuffer 0 (jm_length_0 l_stringBuffer))
        (jm_append_1 l_stringBuffer (JR.lexicalField this 'f_XSLPATH))
        (jm_append_1 l_stringBuffer "configuration")
        (jm_append_1 l_stringBuffer (slot-value (AbPathData.jm_getInstance_0) 'f_SEPARATOR))
        (setf (JR.lexicalField this 'f_CONFIGURATIONPATH) (jm_toString_0 l_stringBuffer))
        (jm_delete_2 l_stringBuffer 0 (jm_length_0 l_stringBuffer))
        (jm_append_1 l_stringBuffer (JR.lexicalField this 'f_CONFIGURATIONPATH))
        (jm_append_1 l_stringBuffer "user")
        (jm_append_1 l_stringBuffer (slot-value (AbPathData.jm_getInstance_0) 'f_SEPARATOR))
        (setf (JR.lexicalField this 'f_USERCONFIGURATIONPATH) (jm_toString_0 l_stringBuffer))
        (jm_delete_2 l_stringBuffer 0 (jm_length_0 l_stringBuffer))
        (jm_append_1 l_stringBuffer (JR.lexicalField this 'f_CONFIGURATIONPATH))
        (jm_append_1 l_stringBuffer "context")
        (jm_append_1 l_stringBuffer (slot-value (AbPathData.jm_getInstance_0) 'f_SEPARATOR))
        (setf (JR.lexicalField this 'f_CONTEXTCONFIGURATIONPATH) (jm_toString_0 l_stringBuffer))
        (jm_delete_2 l_stringBuffer 0 (jm_length_0 l_stringBuffer))))
  this)


(JR.classPackage "FREEBLISKET_PATH_GLOBALS" "org.allbinary.globals")

