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

(defclass InitInfo (JObject)
  ((f_TESTING :initform nil)
   (f_MAINPATH :initform nil)
   (f_TESTHTMLPATH :initform nil)
   (f_testing :initform nil)
   (f_mainPath :initform nil)
   (f_testHtmlPath :initform nil)
   (f_hasRead :initform nil)))

(defvar InitInfo.jcell_instance :jnone)
(defun InitInfo.jstatic_instance ()
  (when (eq InitInfo.jcell_instance :jnone) (setq InitInfo.jcell_instance nil) (setq InitInfo.jcell_instance (InitInfo.jnew_0)))
  InitInfo.jcell_instance)
(defun InitInfo.jset_instance (value) (setq InitInfo.jcell_instance value))
(gv-define-simple-setter InitInfo.jstatic_instance InitInfo.jset_instance)

    
(defun InitInfo.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (InitInfo.jstatic_instance)))))

    
(defun InitInfo.jnew_0 ()
  (let ((this (make-instance 'InitInfo)))
    (InitInfo.jinit_0 this)
    this))

(defun InitInfo.jinit_0 (this)
    (setf (slot-value this 'f_TESTING) "TESTING")
    (setf (slot-value this 'f_MAINPATH) "MAINPATH")
    (setf (slot-value this 'f_TESTHTMLPATH) "TESTHTMLPATH")
    (setf (slot-value this 'f_testing) nil)
    (setf (slot-value this 'f_mainPath) nil)
    (setf (slot-value this 'f_testHtmlPath) nil)
    (setf (slot-value this 'f_hasRead) nil)
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_set_0) (cl-defgeneric jm_set_0 (this)))
(cl-defmethod jm_set_0 ((this InitInfo))
  (let (l_initInfoEntity)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_initInfoEntity (InitInfoEntity.jnew_0))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_PRELOADER))
                (progn
                (PreLogUtil.jm_put_3 "created entity" "InitInfo" "set()")))
            (if (not (jm_is_0 l_initInfoEntity))
                (progn
                (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_PRELOADER))
                    (progn
                    (PreLogUtil.jm_put_3 "adding" "InitInfo" "set()")))
                (jm_add_0 l_initInfoEntity))
                (progn
                (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_PRELOADER))
                    (progn
                    (PreLogUtil.jm_put_3 "update" "InitInfo" "set()")))
                (jm_update_0 l_initInfoEntity)))
            (setf (JR.lexicalField this 'f_hasRead) nil)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_PRELOADERERROR))
                (progn
                (PreLogUtil.jm_putOE_4 "error" "InitInfo" "set()" l_e))))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_set_1) (cl-defgeneric jm_set_1 (this p1)))
(cl-defmethod jm_set_1 ((this InitInfo) l_hashMap)
  (let ()
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf (JR.lexicalField this 'f_testing) (jm_get_1 l_hashMap (JR.lexicalField this 'f_TESTING)))
            (setf (JR.lexicalField this 'f_mainPath) (AbPath.jnew_2 (jm_get_1 l_hashMap (JR.lexicalField this 'f_MAINPATH)) (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING)))
            (setf (JR.lexicalField this 'f_testHtmlPath) (AbPath.jnew_2 (jm_get_1 l_hashMap (JR.lexicalField this 'f_TESTHTMLPATH)) (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING)))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_PRELOADERERROR))
                (progn
                (PreLogUtil.jm_putOE_4 "error" "InitInfo" "set()" l_e))))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_get_0) (cl-defgeneric jm_get_0 (this)))
(cl-defmethod jm_get_0 ((this InitInfo))
  (let (l_initInfoEntity)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf (JR.lexicalField this 'f_testing) nil)
            (setf (JR.lexicalField this 'f_mainPath) nil)
            (setf (JR.lexicalField this 'f_testHtmlPath) nil)
            (setf l_initInfoEntity (InitInfoEntity.jnew_0))
            (jm_get_0 l_initInfoEntity)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_PRELOADERERROR))
                (progn
                (PreLogUtil.jm_putOE_4 "error" "InitInfo" "set()" l_e)))
            (cl-return-from jreturn))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_setHasRead_1) (cl-defgeneric jm_setHasRead_1 (this p1)))
(cl-defmethod jm_setHasRead_1 ((this InitInfo) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_hasRead) l_value))))

    
(unless (fboundp 'jm_updateIfNeeded_0) (cl-defgeneric jm_updateIfNeeded_0 (this)))
(cl-defmethod jm_updateIfNeeded_0 ((this InitInfo))
  (let ()
    (cl-block jreturn
        (condition-case jcaught (progn
            (if (not (JR.lexicalField this 'f_hasRead))
                (progn
                (setf (JR.lexicalField this 'f_hasRead) t)
                (jm_get_0 this)))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_PRELOADERERROR))
                (progn
                (PreLogUtil.jm_putOE_4 "error" "InitInfo" "updateIfNeeded()" l_e)))
            (cl-return-from jreturn))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_isTesting_0) (cl-defgeneric jm_isTesting_0 (this)))
(cl-defmethod jm_isTesting_0 ((this InitInfo))
  (let ()
    (cl-block jreturn
        (condition-case jcaught (progn
            (jm_updateIfNeeded_0 this)
            (cl-return-from jreturn (jm_getFromString_1 (BooleanUtil.jm_getInstance_0) (JR.lexicalField this 'f_testing)))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_PRELOADERERROR))
                (progn
                (PreLogUtil.jm_putOE_4 "error" "InitInfo" "updateIfNeeded()" l_e)))
            (cl-return-from jreturn nil))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_getTesting_0) (cl-defgeneric jm_getTesting_0 (this)))
(cl-defmethod jm_getTesting_0 ((this InitInfo))
  (let ()
    (cl-block jreturn
        (jm_updateIfNeeded_0 this)
        (cl-return-from jreturn (JR.lexicalField this 'f_testing)))))

    
(unless (fboundp 'jm_getTestHtmlPath_0) (cl-defgeneric jm_getTestHtmlPath_0 (this)))
(cl-defmethod jm_getTestHtmlPath_0 ((this InitInfo))
  (let ()
    (cl-block jreturn
        (jm_updateIfNeeded_0 this)
        (if (not (null (JR.lexicalField this 'f_testHtmlPath)))
            (progn
            (cl-return-from jreturn (jm_toString_0 (JR.lexicalField this 'f_testHtmlPath))))
            (progn
            (cl-return-from jreturn nil))))))

    
(unless (fboundp 'jm_getMainPath_0) (cl-defgeneric jm_getMainPath_0 (this)))
(cl-defmethod jm_getMainPath_0 ((this InitInfo))
  (let ()
    (cl-block jreturn
        (jm_updateIfNeeded_0 this)
        (if (not (null (JR.lexicalField this 'f_mainPath)))
            (progn
            (cl-return-from jreturn (jm_toString_0 (JR.lexicalField this 'f_mainPath))))
            (progn
            (cl-return-from jreturn nil))))))

    
(unless (fboundp 'jm_setTesting_1) (cl-defgeneric jm_setTesting_1 (this p1)))
(cl-defmethod jm_setTesting_1 ((this InitInfo) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_testing) l_value))))

    
(unless (fboundp 'jm_setTestHtmlPath_1) (cl-defgeneric jm_setTestHtmlPath_1 (this p1)))
(cl-defmethod jm_setTestHtmlPath_1 ((this InitInfo) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_testHtmlPath) l_value))))

    
(unless (fboundp 'jm_setMainPath_1) (cl-defgeneric jm_setMainPath_1 (this p1)))
(cl-defmethod jm_setMainPath_1 ((this InitInfo) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_mainPath) l_value))))

    
(unless (fboundp 'jm_isMainPathValid_1) (cl-defgeneric jm_isMainPathValid_1 (this p1)))
(cl-defmethod jm_isMainPathValid_1 ((this InitInfo) l_abPath)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn t))))

    
(unless (fboundp 'jm_isTestHtmlPathValid_1) (cl-defgeneric jm_isTestHtmlPathValid_1 (this p1)))
(cl-defmethod jm_isTestHtmlPathValid_1 ((this InitInfo) l_abPath)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn t))))

    
(unless (fboundp 'jm_isTestingValid_1) (cl-defgeneric jm_isTestingValid_1 (this p1)))
(cl-defmethod jm_isTestingValid_1 ((this InitInfo) l_testing)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_isStringBoolean_1 (BooleanUtil.jm_getInstance_0) l_testing)))))

    
(unless (fboundp 'jm_toHashMap_0) (cl-defgeneric jm_toHashMap_0 (this)))
(cl-defmethod jm_toHashMap_0 ((this InitInfo))
  (let (l_hashMap)
    (cl-block jreturn
        (setf l_hashMap (jm_createHashMap_0 (StdUtil.jm_getInstance_0)))
        (jm_put_2 l_hashMap (JR.lexicalField this 'f_TESTING) (jm_getTesting_0 this))
        (jm_put_2 l_hashMap (JR.lexicalField this 'f_MAINPATH) (jm_getMainPath_0 this))
        (jm_put_2 l_hashMap (JR.lexicalField this 'f_TESTHTMLPATH) (jm_getTestHtmlPath_0 this))
        (cl-return-from jreturn l_hashMap))))


(JR.classPackage "InitInfo" "org.allbinary.business.init")

