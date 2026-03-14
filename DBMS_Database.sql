-- ============================================================
-- DATASET FILE 
-- ============================================================

USE dbms_surplus_food;

INSERT INTO Donor (name, phone, email, city, address, lat, lon) VALUES
('Amit Sharma', '9811110001', 'amit.sharma@example.com', 'Mumbai', 'Andheri East', 19.1187, 72.8433),
('Riya Mehta', '9822220002', 'riya.mehta@example.com', 'Delhi', 'Rohini Sector 9', 28.7021, 77.1015),
('Suresh Verma', '9833330003', 'suresh.verma@example.com', 'Pune', 'Kothrud', 18.5205, 73.8567),
('Neha Singh', '9844440004', 'neha.singh@example.com', 'Bangalore', 'BTM Layout', 12.9166, 77.6101),
('Kunal Bhatia', '9855550005', 'kunal.bhatia@example.com', 'Chennai', 'T Nagar', 13.0418, 80.2337),
('Pooja Nair', '9866660006', 'pooja.nair@example.com', 'Hyderabad', 'Gachibowli', 17.4401, 78.3489),
('Rahul Joshi', '9877770007', 'rahul.joshi@example.com', 'Kolkata', 'Salt Lake', 22.5726, 88.3639),
('Priya Menon', '9888880008', 'priya.menon@example.com', 'Jaipur', 'Malviya Nagar', 26.9124, 75.7873),
('Rohan Gupta', '9899990009', 'rohan.gupta@example.com', 'Indore', 'Vijay Nagar', 22.7196, 75.8577),
('Simran Kaur', '9810100010', 'simran.kaur@example.com', 'Ahmedabad', 'Navrangpura', 23.0225, 72.5714),

('Deepak Jain', '9820200011', 'deepak.jain@example.com', 'Lucknow', 'Hazratganj', 26.8467, 80.9462),
('Aarti Mishra', '9830300012', 'aarti.mishra@example.com', 'Surat', 'Adajan', 21.1702, 72.8311),
('Manish Patel', '9840400013', 'manish.patel@example.com', 'Nagpur', 'Dharampeth', 21.1458, 79.0882),
('Sneha Reddy', '9850500014', 'sneha.reddy@example.com', 'Vizag', 'MVP Colony', 17.6868, 83.2185),
('Harsh Kapoor', '9860600015', 'harsh.kapoor@example.com', 'Bhopal', 'Arera Colony', 23.2599, 77.4126),
('Gauri Kulkarni', '9870700016', 'gauri.kulkarni@example.com', 'Thane', 'Ghodbunder Road', 19.2183, 72.9781),
('Vikram Rao', '9880800017', 'vikram.rao@example.com', 'Kochi', 'Kaloor', 9.9312, 76.2673),
('Tanvi Desai', '9890900018', 'tanvi.desai@example.com', 'Noida', 'Sector 62', 28.5355, 77.3910),
('Aditya Malhotra', '9811210019', 'aditya.malhotra@example.com', 'Gurgaon', 'DLF Phase 3', 28.4595, 77.0266),
('Ishita Shah', '9821310020', 'ishita.shah@example.com', 'Chandigarh', 'Sector 17', 30.7333, 76.7794),

('Ankit Soni', '9831410021', 'ankit.soni@example.com', 'Patna', 'Rajendra Nagar', 25.5941, 85.1376),
('Nidhi Khanna', '9841510022', 'nidhi.khanna@example.com', 'Mysore', 'VV Mohalla', 12.2958, 76.6394),
('Jay Thakur', '9851610023', 'jay.thakur@example.com', 'Kanpur', 'Swaroop Nagar', 26.4499, 80.3319),
('Rashmi Rao', '9861710024', 'rashmi.rao@example.com', 'Coimbatore', 'RS Puram', 11.0168, 76.9558),
('Tarun Jain', '9871810025', 'tarun.jain@example.com', 'Vadodara', 'Alkapuri', 22.3072, 73.1812),
('Meera Pillai', '9881910026', 'meera.pillai@example.com', 'Raipur', 'Telibandha', 21.2514, 81.6296),
('Arjun Meena', '9892010027', 'arjun.meena@example.com', 'Udaipur', 'Hiran Magri', 24.5854, 73.7125),
('Sanya Kapoor', '9812110028', 'sanya.kapoor@example.com', 'Ranchi', 'Lalpur', 23.3441, 85.3096),
('Kabir Khan', '9822210029', 'kabir.khan@example.com', 'Jodhpur', 'Shastri Nagar', 26.2389, 73.0243),
('Divya Singh', '9832310030', 'divya.singh@example.com', 'Goa', 'Panaji', 15.4909, 73.8278),

('Arnav Shetty', '9842410031', 'arnav.shetty@example.com', 'Mangalore', 'Bejai', 12.9141, 74.8560),
('Bhavna Yadav', '9852510032', 'bhavna.yadav@example.com', 'Guwahati', 'Dispur', 26.1445, 91.7362),
('Ritik Chauhan', '9862610033', 'ritik.chauhan@example.com', 'Faridabad', 'Sector 16', 28.4089, 77.3178),
('Charu Jain', '9872710034', 'charu.jain@example.com', 'Varanasi', 'Assi Ghat', 25.3176, 82.9739),
('Nitin Vora', '9882810035', 'nitin.vora@example.com', 'Surat', 'Vesu', 21.1702, 72.8311),
('Shruti Mishra', '9892910036', 'shruti.mishra@example.com', 'Indore', 'Bhawar Kuan', 22.7196, 75.8577),
('Akash Tiwari', '9813010037', 'akash.tiwari@example.com', 'Bhopal', 'TT Nagar', 23.2599, 77.4126),
('Rhea Oberoi', '9823110038', 'rhea.oberoi@example.com', 'Ambala', 'Model Town', 30.3782, 76.7767),
('Manav Arora', '9833210039', 'manav.arora@example.com', 'Shimla', 'Lakkar Bazaar', 31.1048, 77.1734),
('Kritika Nanda', '9843310040', 'kritika.nanda@example.com', 'Haridwar', 'Shivalik Nagar', 29.9457, 78.1642),

('Dev Sen', '9853410041', 'dev.sen@example.com', 'Siliguri', 'Hillcart Road', 26.7271, 88.3953),
('Ayesha Khan', '9863510042', 'ayesha.khan@example.com', 'Aligarh', 'University Road', 27.8974, 78.0880),
('Farhan Qureshi', '9873610043', 'farhan.q@example.com', 'Bhubaneswar', 'Saheed Nagar', 20.2961, 85.8245),
('Tamanna Arora', '9883710044', 'tamanna.arora@example.com', 'Puri', 'Grand Road', 19.8135, 85.8312),
('Karan Kohli', '9893810045', 'karan.kohli@example.com', 'Jammu', 'Gandhi Nagar', 32.7266, 74.8570),
('Sakshi Saxena', '9813910046', 'sakshi.saxena@example.com', 'Agra', 'Tajganj', 27.1767, 78.0081),
('Amitabh Rao', '9824010047', 'amitabh.rao@example.com', 'Gwalior', 'City Center', 26.2183, 78.1828),
('Tanya Verma', '9834110048', 'tanya.verma@example.com', 'Rewa', 'Saman Tiraha', 24.5373, 81.3037),
('Mohit Suri', '9844210049', 'mohit.suri@example.com', 'Jabalpur', 'Napier Town', 23.1815, 79.9864),
('Anisha Paul', '9854310050', 'anisha.paul@example.com', 'Dehradun', 'Rajpur Road', 30.3165, 78.0322);

-- ---------------------------
-- 2) NGOs 
-- ---------------------------

INSERT INTO NGO (name, phone, email, city, address, capacity, lat, lon) VALUES
('Feeding India Foundation', '9000101001', 'contact@feedingindia.org', 'Mumbai', 'Bandra West', 10, 19.0678, 72.8265),
('Hope Welfare Trust', '9000101002', 'hello@hopewelfare.org', 'Delhi', 'Karol Bagh', 8, 28.6510, 77.1900),
('Annapurna Seva Group', '9000101003', 'info@annapurna.org', 'Pune', 'Shivaji Nagar', 12, 18.5200, 73.8567),
('Udaan NGO', '9000101004', 'team@udaan.org', 'Bangalore', 'Whitefield', 6, 12.9698, 77.7500),
('Helping Hearts Society', '9000101005', 'help@hearts.org', 'Kolkata', 'Park Street', 9, 22.5531, 88.3639),
('Anmol Foundation', '9000101006', 'team@anmoltrust.org', 'Chennai', 'Adyar', 7, 13.0067, 80.2579),
('Sahaayata Mission', '9000101007', 'support@sahaayata.org', 'Hyderabad', 'Madhapur', 10, 17.4474, 78.3762),
('Jan Chetna', '9000101008', 'contact@janchetna.org', 'Jaipur', 'Vaishali Nagar', 6, 26.9123, 75.7872),
('Nayi Disha Care', '9000101009', 'support@nayidisha.org', 'Ahmedabad', 'Ashram Road', 5, 23.0300, 72.5800),
('WeFood India', '9000101010', 'team@wefoodindia.org', 'Indore', 'MG Road', 8, 22.7196, 75.8577),

('Khushi Helping Hand', '9000101011', 'help@khushi.org', 'Thane', 'Panchpakhadi', 7, 19.2188, 72.9780),
('Goodwill Foundation', '9000101012', 'info@goodwill.org', 'Kochi', 'Marine Drive', 9, 9.9674, 76.2421),
('Smile Relief Trust', '9000101013', 'hello@smilerelief.org', 'Lucknow', 'Gomti Nagar', 6, 26.8469, 80.9462),
('Care India Society', '9000101014', 'support@careindia.org', 'Surat', 'City Light', 8, 21.1706, 72.8313),
('Helping Hands Network', '9000101015', 'help@hhnetwork.org', 'Nagpur', 'Sadar', 5, 21.1498, 79.0806),
('Aasra Foundation', '9000101016', 'contact@aasra.org', 'Vizag', 'Beach Road', 7, 17.6862, 83.2185),
('Roti Ghar Initiative', '9000101017', 'info@rotighar.org', 'Bhopal', 'MP Nagar', 10, 23.2430, 77.4340),
('Asha Jyoti Mission', '9000101018', 'team@ashajyoti.org', 'Noida', 'Sector 15', 6, 28.535,
 77.391),
('Amrit Bhoj Trust', '9000101019', 'contact@amritbhoj.org', 'Gurgaon', 'MG Road', 8, 28.4595, 77.0266),
('Sparsh Foundation', '9000101020', 'hello@sparshindia.org', 'Chandigarh', 'Sector 22', 5, 30.7333, 76.7794);


