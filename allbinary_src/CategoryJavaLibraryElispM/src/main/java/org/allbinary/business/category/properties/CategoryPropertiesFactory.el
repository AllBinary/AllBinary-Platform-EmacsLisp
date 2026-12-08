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
;;;; package org.allbinary.business.category.properties

(defclass CategoryPropertiesFactory (JObject)
  ((f_logUtil :initform nil)
   (f_categoryPropertiesInterface :initform nil)))

(JR.registerInterfaces (quote CategoryPropertiesFactory) (quote (CategoryPropertiesFactoryInterface )))

    
(defun CategoryPropertiesFactory.jnew_1 (l_name)
  (let ((this (make-instance 'CategoryPropertiesFactory)))
    (CategoryPropertiesFactory.jinit_1 this l_name)
    this))

(defun CategoryPropertiesFactory.jinit_1 (this l_name)
  (JR.overload (list
    (list (function CategoryPropertiesFactory.jinit_1__1) (list "?" "S"))
    (list (function CategoryPropertiesFactory.jinit_1__2) (list "?" "L:Node"))
    (list (function CategoryPropertiesFactory.jinit_1__3) (list "?" "L:HashMap"))) this l_name))

(defun CategoryPropertiesFactory.jinit_1__1 (this l_name)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_categoryPropertiesInterface) (CategoryProperties.jnew_1 l_name))))
  this)

    
(defun CategoryPropertiesFactory.jinit_1__2 (this l_node)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_categoryPropertiesInterface) (CategoryProperties.jnew_1 l_node))))
  this)

    
(defun CategoryPropertiesFactory.jinit_1__3 (this l_categoryPropertiesHashMap)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_categoryPropertiesInterface) (CategoryProperties.jnew_1 l_categoryPropertiesHashMap))))
  this)

    
(unless (fboundp 'jm_getInstance_0) (cl-defgeneric jm_getInstance_0 (this)))
(cl-defmethod jm_getInstance_0 ((this CategoryPropertiesFactory))
  (let (l_commonStrings)
    (cl-block jreturn
        (condition-case jcaught (progn
            (cl-return-from jreturn (JR.lexicalField this 'f_categoryPropertiesInterface))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_commonStrings (CommonStrings.jm_getInstance_0))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_ENTITYFACTORYERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value l_commonStrings 'f_EXCEPTION) this (slot-value l_commonStrings 'f_GET_INSTANCE) l_e)))
            (cl-return-from jreturn nil))) (t (signal (car jcaught) (cdr jcaught)))))))))
(JR.inheritStatics "CategoryPropertiesFactory" "CategoryPropertiesFactoryInterface")


(JR.classPackage "CategoryPropertiesFactory" "org.allbinary.business.category.properties")

