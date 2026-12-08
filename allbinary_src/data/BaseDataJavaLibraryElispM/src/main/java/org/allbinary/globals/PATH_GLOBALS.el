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

(defclass PATH_GLOBALS (JObject)
  ((f_DATA_PATH :initform nil)
   (f_INIT_PATH :initform nil)
   (f_VIEWS_PATH :initform nil)
   (f_LOG_PATH :initform nil)
   (f_BACKUP_PATH :initform nil)))

(defvar PATH_GLOBALS.jcell_instance :jnone)
(defun PATH_GLOBALS.jstatic_instance ()
  (when (eq PATH_GLOBALS.jcell_instance :jnone) (setq PATH_GLOBALS.jcell_instance nil) (setq PATH_GLOBALS.jcell_instance (PATH_GLOBALS.jnew_0)))
  PATH_GLOBALS.jcell_instance)
(defun PATH_GLOBALS.jset_instance (value) (setq PATH_GLOBALS.jcell_instance value))
(gv-define-simple-setter PATH_GLOBALS.jstatic_instance PATH_GLOBALS.jset_instance)

    
(defun PATH_GLOBALS.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (PATH_GLOBALS.jstatic_instance)))))

    
(defun PATH_GLOBALS.jnew_0 ()
  (let ((this (make-instance 'PATH_GLOBALS)))
    (PATH_GLOBALS.jinit_0 this)
    this))

(defun PATH_GLOBALS.jinit_0 (this)
    
    
    
    
    
  (let (l_stringBuffer l_abPathData)
    (cl-block jreturn
        (setf l_stringBuffer (StringMaker.jnew_0))
        (setf l_abPathData (AbPathData.jm_getInstance_0))
        (jm_append_1 l_stringBuffer "data")
        (jm_append_1 l_stringBuffer (slot-value l_abPathData 'f_SEPARATOR))
        (setf (JR.lexicalField this 'f_DATA_PATH) (jm_toString_0 l_stringBuffer))
        (jm_delete_2 l_stringBuffer 0 (jm_length_0 l_stringBuffer))
        (jm_append_1 l_stringBuffer (JR.lexicalField this 'f_DATA_PATH))
        (jm_append_1 l_stringBuffer (slot-value (CommonStrings.jm_getInstance_0) 'f_INIT))
        (jm_append_1 l_stringBuffer (slot-value l_abPathData 'f_SEPARATOR))
        (setf (JR.lexicalField this 'f_INIT_PATH) (jm_toString_0 l_stringBuffer))
        (jm_delete_2 l_stringBuffer 0 (jm_length_0 l_stringBuffer))
        (jm_append_1 l_stringBuffer (JR.lexicalField this 'f_DATA_PATH))
        (jm_append_1 l_stringBuffer "log")
        (jm_append_1 l_stringBuffer (slot-value l_abPathData 'f_SEPARATOR))
        (setf (JR.lexicalField this 'f_LOG_PATH) (jm_toString_0 l_stringBuffer))
        (jm_delete_2 l_stringBuffer 0 (jm_length_0 l_stringBuffer))
        (jm_append_1 l_stringBuffer (JR.lexicalField this 'f_DATA_PATH))
        (jm_append_1 l_stringBuffer "backup")
        (jm_append_1 l_stringBuffer (slot-value l_abPathData 'f_SEPARATOR))
        (setf (JR.lexicalField this 'f_BACKUP_PATH) (jm_toString_0 l_stringBuffer))
        (jm_delete_2 l_stringBuffer 0 (jm_length_0 l_stringBuffer))
        (jm_append_1 l_stringBuffer (JR.lexicalField this 'f_INIT_PATH))
        (jm_append_1 l_stringBuffer "views")
        (jm_append_1 l_stringBuffer (slot-value l_abPathData 'f_SEPARATOR))
        (setf (JR.lexicalField this 'f_VIEWS_PATH) (jm_toString_0 l_stringBuffer))))
  this)


(JR.classPackage "PATH_GLOBALS" "org.allbinary.globals")

