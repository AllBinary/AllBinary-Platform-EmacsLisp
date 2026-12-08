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
;;;; package org.allbinary.business.init

(defclass WeblisketFinder (JObject)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)
   (f_subDirectory :initform nil)))

(defvar WeblisketFinder.jcell_instance :jnone)
(defun WeblisketFinder.jstatic_instance ()
  (when (eq WeblisketFinder.jcell_instance :jnone) (setq WeblisketFinder.jcell_instance nil) (setq WeblisketFinder.jcell_instance (WeblisketFinder.jnew_0)))
  WeblisketFinder.jcell_instance)
(defun WeblisketFinder.jset_instance (value) (setq WeblisketFinder.jcell_instance value))
(gv-define-simple-setter WeblisketFinder.jstatic_instance WeblisketFinder.jset_instance)

(defvar WeblisketFinder.jcell_KEY :jnone)
(defun WeblisketFinder.jstatic_KEY ()
  (when (eq WeblisketFinder.jcell_KEY :jnone) (setq WeblisketFinder.jcell_KEY nil) (setq WeblisketFinder.jcell_KEY "installerdata.dat"))
  WeblisketFinder.jcell_KEY)
(defun WeblisketFinder.jset_KEY (value) (setq WeblisketFinder.jcell_KEY value))
(gv-define-simple-setter WeblisketFinder.jstatic_KEY WeblisketFinder.jset_KEY)

    
(defun WeblisketFinder.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (WeblisketFinder.jstatic_instance)))))

    
(defun WeblisketFinder.jnew_0 ()
  (let ((this (make-instance 'WeblisketFinder)))
    (WeblisketFinder.jinit_0 this)
    this))

(defun WeblisketFinder.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    (setf (slot-value this 'f_subDirectory) (SubDirectory.jm_getInstance_0))
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_findAll_1) (cl-defgeneric jm_findAll_1 (this p1)))
(cl-defmethod jm_findAll_1 ((this WeblisketFinder) l_path)
  (let ()
    (cl-block jreturn
        (condition-case jcaught (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this "findAll")
            (cl-return-from jreturn (jm_search_2 (JR.lexicalField this 'f_subDirectory) (WeblisketFinder.jstatic_KEY) (AbFile.jm_createAbFile_1 l_path)))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "findAll" l_e)
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_PRELOADERERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "findAll" l_e)))
            (cl-return-from jreturn nil))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_getInstallationPath_1) (cl-defgeneric jm_getInstallationPath_1 (this p1)))
(cl-defmethod jm_getInstallationPath_1 ((this WeblisketFinder) l_file)
  (let (l_filePath l_end)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_filePath (jm_getPath_0 l_file))
            (setf l_end (JR.indexOf l_filePath (WeblisketFinder.jstatic_KEY)))
            (if (< l_end 0)
                (progn
                (cl-return-from jreturn nil)))
            (cl-return-from jreturn (JR.substring l_filePath 0 l_end))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_PRELOADERERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "getInstallationPath" l_e)))
            (cl-return-from jreturn nil))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(defun WeblisketFinder.jm_main_1 (l_args)
  (let (l_stringUtil l_vector)
    (cl-block jreturn
        (setf l_stringUtil (StringUtil.jm_getInstance_0))
        (setf l_vector (jm_findAll_1 (WeblisketFinder.jm_getInstance_0) (slot-value l_stringUtil 'f_EMPTY_STRING)))
        (JR.println (JR.str (jm_size_0 l_vector))))))


(JR.classPackage "WeblisketFinder" "org.allbinary.business.init")

