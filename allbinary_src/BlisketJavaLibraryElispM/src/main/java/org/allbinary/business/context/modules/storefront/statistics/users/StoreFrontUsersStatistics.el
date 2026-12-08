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
;;;; package org.allbinary.business.context.modules.storefront.statistics.users

(defclass StoreFrontUsersStatistics (JObject)
  ((f_totalNumberOfUsers :initform nil)
   (f_totalUsersByRoleHashMap :initform nil)))

(JR.registerInterfaces (quote StoreFrontUsersStatistics) (quote (StoreFrontUsersStatisticsInterface )))

    
(defun StoreFrontUsersStatistics.jnew_1 (l_storeFrontInterface)
  (let ((this (make-instance 'StoreFrontUsersStatistics)))
    (StoreFrontUsersStatistics.jinit_1 this l_storeFrontInterface)
    this))

(defun StoreFrontUsersStatistics.jinit_1 (this l_storeFrontInterface)
    
    
  (let (l_userEntityInterface l_userVector l_size l_userInterface l_nextUserRole l_currentNumberOfUsersForRole l_index)
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_totalUsersByRoleHashMap) (jm_createHashMap_0 (StdUtil.jm_getInstance_0)))
        (setf l_userEntityInterface (UserEntityFactory.jm_getInstance_0))
        (setf l_userVector (jm_getCustomers_0 l_userEntityInterface))
        (setf (JR.lexicalField this 'f_totalNumberOfUsers) (jm_size_0 l_userVector))
        (setf l_size (jm_size_0 l_userVector))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_userInterface (jm_get_1 l_userVector l_index))
            (setf l_nextUserRole (jm_getRole_0 l_userInterface))
            (setf l_currentNumberOfUsersForRole (jm_getNewTotal_1 this l_nextUserRole))
            (jm_put_2 (JR.lexicalField this 'f_totalUsersByRoleHashMap) l_nextUserRole l_currentNumberOfUsersForRole))
                (setf l_index (JR.i32 (+ l_index 1))))))))
  this)

    
(unless (fboundp 'jm_getNewTotal_1) (cl-defgeneric jm_getNewTotal_1 (this p1)))
(cl-defmethod jm_getNewTotal_1 ((this StoreFrontUsersStatistics) l_userRole)
  (let (l_numberOfUsersForRoleLong)
    (cl-block jreturn
        (setf l_numberOfUsersForRoleLong (jm_get_1 (JR.lexicalField this 'f_totalUsersByRoleHashMap) l_userRole))
        (if (null l_numberOfUsersForRoleLong)
            (progn
            (setf l_numberOfUsersForRoleLong 0)))
        (cl-return-from jreturn (JR.i64 (+ (jm_longValue_0 l_numberOfUsersForRoleLong) 1))))))

    
(unless (fboundp 'jm_getNumberOfUsers_0) (cl-defgeneric jm_getNumberOfUsers_0 (this)))
(cl-defmethod jm_getNumberOfUsers_0 ((this StoreFrontUsersStatistics))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_totalNumberOfUsers)))))

    
(unless (fboundp 'jm_getNumberOfUsersByRole_1) (cl-defgeneric jm_getNumberOfUsersByRole_1 (this p1)))
(cl-defmethod jm_getNumberOfUsersByRole_1 ((this StoreFrontUsersStatistics) l_role)
  (let (l_totalForRole)
    (cl-block jreturn
        (setf l_totalForRole (jm_get_1 (JR.lexicalField this 'f_totalUsersByRoleHashMap) l_role))
        (cl-return-from jreturn l_totalForRole))))

    
(unless (fboundp 'jm_toHashMap_0) (cl-defgeneric jm_toHashMap_0 (this)))
(cl-defmethod jm_toHashMap_0 ((this StoreFrontUsersStatistics))
  (let (l_hashMap l_setOfUserRoles l_nextUserRole l_userRoleArray l_size l_totalForRole l_index)
    (cl-block jreturn
        (setf l_hashMap (jm_createHashMap_0 (StdUtil.jm_getInstance_0)))
        (jm_put_2 l_hashMap (slot-value (StoreFrontUsersStatisticsData.jm_getInstance_0) 'f_NUMBEROFUSERS) (jm_toString_0 (jm_getNumberOfUsers_0 this)))
        (setf l_setOfUserRoles (jm_keySet_0 (JR.lexicalField this 'f_totalUsersByRoleHashMap)))
        (setf l_nextUserRole nil)
        (setf l_userRoleArray (jm_toArray_0 l_setOfUserRoles))
        (setf l_size (length l_userRoleArray))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_nextUserRole (aref l_userRoleArray l_index))
            (setf l_totalForRole (jm_get_1 (JR.lexicalField this 'f_totalUsersByRoleHashMap) l_nextUserRole))
            (jm_put_2 l_hashMap (jm_toString_0 l_nextUserRole) (jm_toString_0 l_totalForRole)))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (cl-return-from jreturn l_hashMap))))

    
(unless (fboundp 'jm_toVector_0) (cl-defgeneric jm_toVector_0 (this)))
(cl-defmethod jm_toVector_0 ((this StoreFrontUsersStatistics))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_getKey_0) (cl-defgeneric jm_getKey_0 (this)))
(cl-defmethod jm_getKey_0 ((this StoreFrontUsersStatistics))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))
(JR.inheritStatics "StoreFrontUsersStatistics" "StoreFrontUsersStatisticsInterface")


(JR.classPackage "StoreFrontUsersStatistics" "org.allbinary.business.context.modules.storefront.statistics.users")

