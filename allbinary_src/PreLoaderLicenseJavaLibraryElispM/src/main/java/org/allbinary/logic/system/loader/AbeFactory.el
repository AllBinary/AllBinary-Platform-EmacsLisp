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
;;;; package org.allbinary.logic.system.loader

(defclass AbeFactory (JObject)
  ((f_logUtil :initform nil)
   (f_useCustomLoader :initform nil)))

(defvar AbeFactory.jcell_instance :jnone)
(defun AbeFactory.jstatic_instance ()
  (when (eq AbeFactory.jcell_instance :jnone) (setq AbeFactory.jcell_instance nil) (setq AbeFactory.jcell_instance (AbeFactory.jnew_0)))
  AbeFactory.jcell_instance)
(defun AbeFactory.jset_instance (value) (setq AbeFactory.jcell_instance value))
(gv-define-simple-setter AbeFactory.jstatic_instance AbeFactory.jset_instance)

    
(defun AbeFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (AbeFactory.jstatic_instance)))))

    
(defun AbeFactory.jnew_0 ()
  (let ((this (make-instance 'AbeFactory)))
    (AbeFactory.jinit_0 this)
    this))

(defun AbeFactory.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_useCustomLoader) nil)
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_getInstance_2) (cl-defgeneric jm_getInstance_2 (this p1 p2)))
(cl-defmethod jm_getInstance_2 ((this AbeFactory) l_abeClientInformation l_className)
  (let ()
    (cl-block jreturn
        (condition-case jcaught (progn
            (cl-return-from jreturn (jm_newInstance_0 (jm_getClass_2 this l_abeClientInformation l_className)))) (error (cond
 ((JR.catchMatches jcaught (quote (LicensingException ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_LOADERERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (JR.concat "Failure for: " l_className) this "getInstance(classname)" l_e)))
            (JR.throw l_e)))
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_LOADERERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (JR.concat "Failure for: " l_className) this "getInstance(classname)" l_e)))
            (cl-return-from jreturn nil))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_getInstance_4) (cl-defgeneric jm_getInstance_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_getInstance_4 ((this AbeFactory) l_abeClientInformation l_className l_classes l_params)
  (let (l_constructor l_parent l_myClass l_loader l_stringBuffer)
    (cl-block jreturn
        (setf l_constructor nil)
        (condition-case jcaught (progn
            (setf l_parent (WebappClassLoaderInfo.jm_getLoader_0))
            (if (JR.lexicalField this 'f_useCustomLoader)
                (progn
                (setf l_loader (AbeClassLoader.jnew_2 l_parent (jm_getKey_2 (AbKeys.jm_getInstance_0) l_abeClientInformation l_className)))
                (setf l_myClass (jm_loadClass_1 l_loader l_className))
                (setf l_constructor (jm_getConstructor_1 l_myClass l_classes))
                (cl-return-from jreturn (jm_newInstance_1 l_constructor l_params)))
                (progn
                (setf l_myClass (jm_loadClass_1 l_parent l_className))
                (setf l_constructor (jm_getConstructor_1 l_myClass l_classes))
                (cl-return-from jreturn (jm_newInstance_1 l_constructor l_params))))) (error (cond
 ((JR.catchMatches jcaught (quote (LicensingException ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_LOADERERROR))
                (progn
                (setf l_stringBuffer (StringMaker.jnew_0))
                (jm_append_1 l_stringBuffer "Failure for: ")
                (jm_append_1 l_stringBuffer l_className)
                (jm_append_1 l_stringBuffer (slot-value (CommonSeps.jm_getInstance_0) 'f_SPACE))
                (jm_append_1 l_stringBuffer (ConstructorUtil.jm_view_2 l_constructor (slot-value (CommonSeps.jm_getInstance_0) 'f_NEW_LINE)))
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (jm_toString_0 l_stringBuffer) this "getInstance(className,params)" l_e)))
            (JR.throw l_e)))
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_LOADERERROR))
                (progn
                (setf l_stringBuffer (StringMaker.jnew_0))
                (jm_append_1 l_stringBuffer "Failure for: ")
                (jm_append_1 l_stringBuffer l_className)
                (jm_append_1 l_stringBuffer (slot-value (CommonSeps.jm_getInstance_0) 'f_SPACE))
                (jm_append_1 l_stringBuffer (ConstructorUtil.jm_view_2 l_constructor (slot-value (CommonSeps.jm_getInstance_0) 'f_NEW_LINE)))
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (jm_toString_0 l_stringBuffer) this "getInstance(className,params)" l_e)))
            (cl-return-from jreturn nil))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_getClass_2) (cl-defgeneric jm_getClass_2 (this p1 p2)))
(cl-defmethod jm_getClass_2 ((this AbeFactory) l_abeClientInformation l_className)
  (let (l_parent l_c l_loader)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_parent (WebappClassLoaderInfo.jm_getLoader_0))
            (if (JR.lexicalField this 'f_useCustomLoader)
                (progn
                (setf l_loader (AbeClassLoader.jnew_2 l_parent (jm_getKey_2 (AbKeys.jm_getInstance_0) l_abeClientInformation l_className)))
                (setf l_c (jm_loadClass_1 l_loader l_className))
                (cl-return-from jreturn l_c))
                (progn
                (setf l_c (jm_loadClass_1 l_parent l_className))
                (cl-return-from jreturn l_c)))) (error (cond
 ((JR.catchMatches jcaught (quote (LicensingException ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_LOADERERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (JR.concat "Failure for: " l_className) this "getClass(className)" l_e)))
            (JR.throw l_e)))
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_LOADERERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (JR.concat "Failure for: " l_className) this "getClass(className)" l_e)))
            (cl-return-from jreturn nil))) (t (signal (car jcaught) (cdr jcaught)))))))))


(JR.classPackage "AbeFactory" "org.allbinary.logic.system.loader")

