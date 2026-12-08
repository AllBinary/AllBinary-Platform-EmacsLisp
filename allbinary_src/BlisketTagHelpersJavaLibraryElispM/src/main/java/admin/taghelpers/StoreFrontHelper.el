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
;;;; package admin.taghelpers

(defclass StoreFrontHelper (TagHelper)
  ((f_storeFrontInterface :initform nil)
   (f_currentLocation :initform nil)
   (f_currentHomeLocation :initform nil)))

    
(defun StoreFrontHelper.jnew_2 (l_hashMap l_pageContext)
  (let ((this (make-instance 'StoreFrontHelper)))
    (StoreFrontHelper.jinit_2 this l_hashMap l_pageContext)
    this))

(defun StoreFrontHelper.jinit_2 (this l_hashMap l_pageContext)
  (JR.superInit "TagHelper" 0 this)
    
    
    
  (let (l_storeName l_stringUtil)
    (cl-block jreturn
        (setf l_storeName (jm_get_1 l_hashMap (slot-value (StoreFrontData.jm_getInstance_0) 'f_NAME)))
        (if (not (null l_storeName))
            (progn
            (setf (JR.lexicalField this 'f_storeFrontInterface) (StoreFrontFactory.jm_getInstance_1 l_storeName))
            (setf (JR.lexicalField this 'f_currentLocation) (jm_all_1 (Replace.jnew_2 (slot-value (CommonSeps.jm_getInstance_0) 'f_SPACE) "%20") (JR.concat (jm_getCurrentHostName_0 (JR.lexicalField this 'f_storeFrontInterface)) (jm_getCurrentHostNamePath_0 (JR.lexicalField this 'f_storeFrontInterface)))))
            (setf (JR.lexicalField this 'f_currentHomeLocation) (jm_all_1 (Replace.jnew_2 (slot-value (CommonSeps.jm_getInstance_0) 'f_SPACE) "%20") (JR.concat (jm_getCurrentHomeHostName_0 (JR.lexicalField this 'f_storeFrontInterface)) (jm_getCurrentHomeHostNamePath_0 (JR.lexicalField this 'f_storeFrontInterface))))))
            (progn
            (setf l_stringUtil (StringUtil.jm_getInstance_0))
            (setf (JR.lexicalField this 'f_storeFrontInterface) (StoreFront.jnew_0))
            (setf (JR.lexicalField this 'f_currentLocation) (slot-value l_stringUtil 'f_EMPTY_STRING))
            (setf (JR.lexicalField this 'f_currentHomeLocation) (slot-value l_stringUtil 'f_EMPTY_STRING))))))
  this)

    
(unless (fboundp 'jm_getCurrentLocation_0) (cl-defgeneric jm_getCurrentLocation_0 (this)))
(cl-defmethod jm_getCurrentLocation_0 ((this StoreFrontHelper))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_currentLocation)))))

    
(unless (fboundp 'jm_getCurrentHomeLocation_0) (cl-defgeneric jm_getCurrentHomeLocation_0 (this)))
(cl-defmethod jm_getCurrentHomeLocation_0 ((this StoreFrontHelper))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_currentHomeLocation)))))
(JR.inheritStatics "StoreFrontHelper" "TagHelper")


(JR.classPackage "StoreFrontHelper" "admin.taghelpers")

