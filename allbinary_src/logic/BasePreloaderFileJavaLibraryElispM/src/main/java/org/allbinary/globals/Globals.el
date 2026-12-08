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

(defclass Globals (JObject)
  ((f_logUtil :initform nil)))

(defvar Globals.jcell_instance :jnone)
(defun Globals.jstatic_instance ()
  (when (eq Globals.jcell_instance :jnone) (setq Globals.jcell_instance nil) (setq Globals.jcell_instance (Globals.jnew_0)))
  Globals.jcell_instance)
(defun Globals.jset_instance (value) (setq Globals.jcell_instance value))
(gv-define-simple-setter Globals.jstatic_instance Globals.jset_instance)

    
(defun Globals.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (Globals.jstatic_instance)))))

    
(defun Globals.jnew_0 ()
  (let ((this (make-instance 'Globals)))
    (Globals.jinit_0 this)
    this))

(defun Globals.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_init_2) (cl-defgeneric jm_init_2 (this p1 p2)))
(cl-defmethod jm_init_2 ((this Globals) l_classLoader l_pathString)
  (let (l_commonStrings l_appUrlGlobals l_stringBuffer l_stringValidationUtil)
    (cl-block jreturn
        (setf l_commonStrings (CommonStrings.jm_getInstance_0))
        (setf l_appUrlGlobals (AppUrlGlobals.jnew_0))
        (jm_setWebappPath_1 l_appUrlGlobals l_pathString)
        (URLGLOBALS.jm_init_1 l_appUrlGlobals)
        (WebappClassLoaderInfo.jm_setLoader_1 l_classLoader)
        (setf l_stringBuffer (StringMaker.jnew_0))
        (jm_append_1 l_stringBuffer "Setting Up AllBinary System Configuration Args: ")
        (jm_append_1 l_stringBuffer l_pathString)
        (jm_append_1 l_stringBuffer " ClassLoader: ")
        (jm_append_1 l_stringBuffer (JR.className l_classLoader))
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 l_stringBuffer) this (slot-value l_commonStrings 'f_INIT))
        (setf l_stringValidationUtil (StringValidationUtil.jm_getInstance_0))
        (if (jm_isEmpty_1 l_stringValidationUtil l_pathString)
            (progn
            (jm_delete_2 l_stringBuffer 0 (jm_length_0 l_stringBuffer))
            (jm_append_1 l_stringBuffer "No Path Provided. Using Process Path: ")
            (jm_append_1 l_stringBuffer l_pathString)
            (jm_append_1 l_stringBuffer (slot-value (CommonSeps.jm_getInstance_0) 'f_SPACE))
            (jm_append_1 l_stringBuffer (slot-value (CommonSeps.jm_getInstance_0) 'f_EQUALS))
            (jm_append_1 l_stringBuffer (slot-value (CommonSeps.jm_getInstance_0) 'f_SPACE))
            (jm_append_1 l_stringBuffer (URLGLOBALS.jm_getWebappPath_0))
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 l_stringBuffer) this (slot-value l_commonStrings 'f_INIT))))
        (jm_delete_2 l_stringBuffer 0 (jm_length_0 l_stringBuffer))
        (jm_append_1 l_stringBuffer "Webapp Path Set To: ")
        (jm_append_1 l_stringBuffer (URLGLOBALS.jm_getWebappPath_0))
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 l_stringBuffer) this (slot-value l_commonStrings 'f_INIT)))))


(JR.classPackage "Globals" "org.allbinary.globals")

