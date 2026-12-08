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

(defclass AbeClassLoader (ClassLoader)
  ((f_logUtil :initform nil)
   (f_abCryptUtil :initform nil)
   (f_LOAD_CLASS :initform nil)
   (f_ENCRYPTED_EXTENSION :initform nil)
   (f_key :initform nil)))

(defvar AbeClassLoader.jcell_classes :jnone)
(defun AbeClassLoader.jstatic_classes ()
  (when (eq AbeClassLoader.jcell_classes :jnone) (setq AbeClassLoader.jcell_classes nil) (setq AbeClassLoader.jcell_classes (jm_createHashMap_0 (StdUtil.jm_getInstance_0))))
  AbeClassLoader.jcell_classes)
(defun AbeClassLoader.jset_classes (value) (setq AbeClassLoader.jcell_classes value))
(gv-define-simple-setter AbeClassLoader.jstatic_classes AbeClassLoader.jset_classes)

(defvar AbeClassLoader.jcell_PATH :jnone)
(defun AbeClassLoader.jstatic_PATH ()
  (when (eq AbeClassLoader.jcell_PATH :jnone) (setq AbeClassLoader.jcell_PATH nil) (setq AbeClassLoader.jcell_PATH nil))
  AbeClassLoader.jcell_PATH)
(defun AbeClassLoader.jset_PATH (value) (setq AbeClassLoader.jcell_PATH value))
(gv-define-simple-setter AbeClassLoader.jstatic_PATH AbeClassLoader.jset_PATH)

    
(defun AbeClassLoader.jnew_2 (l_parent l_key)
  (let ((this (make-instance 'AbeClassLoader)))
    (AbeClassLoader.jinit_2 this l_parent l_key)
    this))

(defun AbeClassLoader.jinit_2 (this l_parent l_key)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "ClassLoader" 1 this l_parent)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_abCryptUtil) (AbCryptUtil.jm_getInstance_0))
    (setf (slot-value this 'f_LOAD_CLASS) "loadClass")
    (setf (slot-value this 'f_ENCRYPTED_EXTENSION) (JR.concat (slot-value (AbPathData.jm_getInstance_0) 'f_EXTENSION_SEP) "abc"))
     nil)
        (setf (JR.lexicalField this 'f_key) l_key)
        (setf (AbeClassLoader.jstatic_PATH) (JR.concat (URLGLOBALS.jm_getWebappPath_0) "WEB-INF/classes/"))))
  this)

    
(unless (fboundp 'jm_findLoadedClass1_1) (cl-defgeneric jm_findLoadedClass1_1 (this p1)))
(cl-defmethod jm_findLoadedClass1_1 ((this AbeClassLoader) l_name)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_get_1 (AbeClassLoader.jstatic_classes) l_name)))))

    
(unless (fboundp 'jm_loadClass_1) (cl-defgeneric jm_loadClass_1 (this p1)))
(cl-defmethod jm_loadClass_1 ((this AbeClassLoader) l_name)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_loadClass_2 this l_name nil)))))

    
(unless (fboundp 'jm_loadClass_2) (cl-defgeneric jm_loadClass_2 (this p1 p2)))
(cl-defmethod jm_loadClass_2 ((this AbeClassLoader) l_name l_resolve)
  (let (l_loadedWith l_logBuffer l_myClass l_normalClass l_classBytes)
    (cl-block jreturn
        (setf l_loadedWith "findLoadedClass1")
        (setf l_logBuffer (LogBuffer.jnew_0))
        (condition-case jcaught (progn
            (setf l_myClass (jm_findLoadedClass1_1 this l_name))
            (if (null l_myClass)
                (progn
                (condition-case jcaught (progn
                    (setf l_loadedWith "super.loadClass")
                    (setf l_normalClass (JR.superCall (quote ClassLoader) (function jm_loadClass_2) this l_name l_resolve))
                    (if (not (null l_normalClass))
                        (progn
                        (cl-return-from jreturn l_normalClass)))) (error (cond
 ((JR.catchMatches jcaught (quote (ClassNotFoundException ))) (let ((l_e (JR.caught jcaught)))
                    (jm_add_1 l_logBuffer (LogFactory.jm_getInstance_4 (JR.concat (JR.concat (JR.concat "Failed to Load Class: " l_name) (JR.unescape "\\nwith: ")) l_loadedWith) this (JR.lexicalField this 'f_LOAD_CLASS) l_e))))
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
                    (jm_add_1 l_logBuffer (LogFactory.jm_getInstance_4 (JR.concat (JR.concat (JR.concat "Failed to Load Class: " l_name) (JR.unescape "\\nwith: ")) l_loadedWith) this (JR.lexicalField this 'f_LOAD_CLASS) l_e))))
 ((JR.catchMatches jcaught (quote (NoClassDefFoundError ))) (let ((l_e (JR.caught jcaught)))
                    (jm_add_1 l_logBuffer (LogFactory.jm_getInstanceF_3 (JR.concat (JR.concat (JR.concat "NoClassDefFoundError Failed Loaded Class: " l_name) (JR.unescape "\\nwith: ")) l_loadedWith) this (JR.lexicalField this 'f_LOAD_CLASS))))) (t (signal (car jcaught) (cdr jcaught))))))
                (setf l_classBytes (jm_loadClassBytesFromFile_1 this l_name))
                (if (null l_classBytes)
                    (progn
                    (JR.throw (JR.newException "ClassNotFoundException" (JR.concat (JR.concat (JR.concat "My Bytes not loaded for: " l_name) (JR.unescape "\\nwith: ")) "loadClassBytes")))))
                (setf l_myClass (jm_defineClass_4 this l_name l_classBytes 0 (length l_classBytes)))
                (if (null l_myClass)
                    (progn
                    (JR.throw (JR.newException "ClassNotFoundException" (JR.concat (JR.concat (JR.concat "My Class Not Defineable for: " l_name) (JR.unescape "\\nwith: ")) "loadClassBytes")))))
                (jm_put_2 (AbeClassLoader.jstatic_classes) l_name l_myClass))
                (progn
                (jm_add_1 l_logBuffer (LogFactory.jm_getInstanceF_3 (JR.concat (JR.concat (JR.concat "Already Loaded: " l_name) (JR.unescape "\\nwith: ")) l_loadedWith) this (JR.lexicalField this 'f_LOAD_CLASS)))))
            (jm_resolveClass_1 this l_myClass)
            (cl-return-from jreturn l_myClass)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_LOADERERROR))
                (progn
                (jm_logAll_0 l_logBuffer)
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (JR.concat (JR.concat (JR.concat "Failure loading: " l_name) (JR.unescape "\\nwith: ")) l_loadedWith) this (JR.lexicalField this 'f_LOAD_CLASS) l_e)))
            (cl-return-from jreturn nil))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_loadClassBytesFromFile_1) (cl-defgeneric jm_loadClassBytesFromFile_1 (this p1)))
(cl-defmethod jm_loadClassBytesFromFile_1 ((this AbeClassLoader) l_name)
  (let (l_in l_cname l_decrypted l_loadedWith)
    (cl-block jreturn
        (setf l_in nil)
        (setf l_cname (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING))
        (condition-case jcaught (progn
            (setf l_cname (JR.concat (JR.concat (AbeClassLoader.jstatic_PATH) (JR.replace l_name ?\. (slot-value (AbPathData.jm_getInstance_0) 'f_SEPARATORCHAR))) (JR.lexicalField this 'f_ENCRYPTED_EXTENSION)))
            (setf l_in (FileInputStream.jnew_1 l_cname))
            (setf l_decrypted (jm_decrypt_2 (JR.lexicalField this 'f_abCryptUtil) l_in (JR.lexicalField this 'f_key)))
            (cl-return-from jreturn l_decrypted)) (error (cond
 ((JR.catchMatches jcaught (quote (IOException ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_LOADERERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (JR.concat (JR.concat (JR.concat "(Before LogBuffer Output) Failure loading Encrypted: " l_name) " File: ") l_cname) "AbeClassLoader" "loadClassBytes" l_e)))
            (jm_close_1 (StreamUtil.jm_getInstance_0) l_in)))
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_loadedWith "loadClassBytes")
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_LOADERERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (JR.concat (JR.concat (JR.concat (JR.concat (JR.concat "(Before LogBuffer Output) Failed to Loaded Class: " l_name) " File: ") l_cname) (JR.unescape "\\nwith: ")) l_loadedWith) this "loadClassBytes" l_e)))))
 ((JR.catchMatches jcaught (quote (NoClassDefFoundError ))) (let ((l_e (JR.caught jcaught)))
            (setf l_loadedWith "loadClassBytes")
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_LOADERERROR))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat (JR.concat (JR.concat (JR.concat (JR.concat "(Before LogBuffer Output) NoClassDefFoundError Failed Loaded Class: " l_name) " File: ") l_cname) (JR.unescape "\\nwith: ")) l_loadedWith) this "loadClassBytes"))))) (t (signal (car jcaught) (cdr jcaught))))))
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_oldLoadClass_2) (cl-defgeneric jm_oldLoadClass_2 (this p1 p2)))
(cl-defmethod jm_oldLoadClass_2 ((this AbeClassLoader) l_name l_resolve)
  (let (l_loadedWith l_myClass l_normalClass l_classBytes)
    (cl-block jreturn
        (setf l_loadedWith "findLoadedClass1")
        (condition-case jcaught (progn
            (setf l_myClass (jm_findLoadedClass1_1 this l_name))
            (if (null l_myClass)
                (progn
                (condition-case jcaught (progn
                    (setf l_loadedWith "super.loadClass")
                    (setf l_normalClass (JR.superCall (quote ClassLoader) (function jm_loadClass_2) this l_name l_resolve))
                    (if (not (null l_normalClass))
                        (progn
                        (cl-return-from jreturn l_normalClass)))) (error (cond
 ((JR.catchMatches jcaught (quote (ClassNotFoundException ))) (let ((l_e (JR.caught jcaught)))
                    (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_LOADER))
                        (progn
                        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat (JR.concat (JR.concat "Failed Loaded Class: " l_name) " with: ") l_loadedWith) this (JR.lexicalField this 'f_LOAD_CLASS))))))
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
                    (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_LOADER))
                        (progn
                        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat (JR.concat (JR.concat "Failed Loaded Class: " l_name) " with: ") l_loadedWith) this (JR.lexicalField this 'f_LOAD_CLASS))))))
 ((JR.catchMatches jcaught (quote (NoClassDefFoundError ))) (let ((l_e (JR.caught jcaught)))
                    (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_LOADER))
                        (progn
                        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat (JR.concat (JR.concat "Failed Loaded Class: " l_name) " with: ") l_loadedWith) this (JR.lexicalField this 'f_LOAD_CLASS)))))) (t (signal (car jcaught) (cdr jcaught))))))
                (setf l_loadedWith "loadClassBytes")
                (setf l_classBytes (jm_loadClassBytesFromFile_1 this l_name))
                (if (null l_classBytes)
                    (progn
                    (JR.throw (JR.newException "ClassNotFoundException" (JR.concat "Bytes not loaded for: " l_name)))))
                (setf l_myClass (jm_defineClass_4 this l_name l_classBytes 0 (length l_classBytes)))
                (if (null l_myClass)
                    (progn
                    (JR.throw (JR.newException "ClassNotFoundException" (JR.concat "Class Not Defineable for: " l_name)))))
                (jm_put_2 (AbeClassLoader.jstatic_classes) l_name l_myClass))
                (progn
                (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_LOADER))
                    (progn
                    (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat (JR.concat (JR.concat "Already Loaded: " l_name) " with: ") l_loadedWith) this (JR.lexicalField this 'f_LOAD_CLASS))))))
            (jm_resolveClass_1 this l_myClass)
            (cl-return-from jreturn l_myClass)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_LOADERERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (JR.concat "Failure loading: " l_name) "AbeClassLoader" (JR.lexicalField this 'f_LOAD_CLASS) l_e)))
            (cl-return-from jreturn nil))) (t (signal (car jcaught) (cdr jcaught)))))))))
(JR.inheritStatics "AbeClassLoader" "ClassLoader")


(JR.classPackage "AbeClassLoader" "org.allbinary.logic.system.loader")

